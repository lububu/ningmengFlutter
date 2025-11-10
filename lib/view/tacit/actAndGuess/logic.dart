import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:mika/bean/act_answer_detail_result.dart';
import 'package:mika/core/audio/audio_player_util.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/contact/data/chat_items/message_type.dart';
import 'package:mika/view/tacit/actAndGuess/state.dart';
import 'package:mika/view/tacit/sayAndGuess/utils/VoiceControlMixin.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../app.dart';
import '../../../bean/act_chat_list.dart';
import '../../../core/permission/permission_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/public_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../event/message_event.dart';
import '../../../main.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/text_input_limit.dart';
import '../../widgets/audio_record.dart';
import 'otherPage/ActAnswerDialog.dart';
import 'otherPage/ActCreateDialog.dart';
import 'otherPage/ActWordRuleDialog.dart';

class ActAndGuessLogic extends GetxController
    with WidgetsBindingObserver, VoiceControlMixin {
  final ActAndGuessState state = ActAndGuessState();

  AudioRecordLogic audioRecordLogic = AudioRecordLogic();

  //此字段不可修改，用来标记我们自己的Emoji聊天的
  static const EMOJI_MESSAGE = "Emoji_message_type";
  final FocusNode focusNode = FocusNode();

  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  UserManager userCenter = Get.find<UserManager>();
  int time = DateTime.now().millisecondsSinceEpoch;
  bool _isLoading = false;

// 添加以下成员变量
  late String _currentAudioPath;
  late FlutterSoundRecorder _audioRecorder;

  //两分钟内聊天不显示时间
  static const _message_interval_time = 2 * 60 * 1000;
  late StreamSubscription<FreshEvent> _subscription;
  late StreamSubscription<ActAndGuessFinishEvent> _subscriptionEnd;
  late StreamSubscription<GroupMessageReadChangeEvent> _subscriptionRead;
  late StreamSubscription<OtherInActAndGuessPage> _subscriptionOnlineStatus;
  StreamSubscription<RecordingDisposition>? _recordingSubscription;

  // var targetCode = "";
  var showStart = "";
  var isAnswer = false;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this); // 注册监听
    ssReportSSEEvent("tacit_perform_im", parameters: {"page_name": "答题页"});
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    final data = Get.arguments as ActAnswerDetailResult;
    state.targetId.value = data.id.toString();
    if (Get.parameters["needFresh"]?.isNotEmpty == true) {
      requestDetail(data?.id);
    }
    final word = data!.question!;
    state.actWords.value = word;
    state.isActor.value = (data!.userCode == userCenter.user?.code);
    state.remainCount.value = data!.remainTimes ?? 3;

    focusNode.addListener(focusChange);
    textController.addListener(onTextChange);
    scrollController.addListener(onScroll);
    _loadEmoj();
    observe();

    _initAudioRecorder();
    initPlayer();
    showStart = Get.parameters["showStart"] ?? "";

    _loadMessage(DateTime.now().millisecondsSinceEpoch, forceFresh: false);
    globalStoreData.otherIsOnLine.value = false;
    MessageManager.syncStatusMessage(
        MessageManager.MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE,
        extData: {"inActPage": true});

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await createRoom();
      final ruleShowKey = state.isActor.value
          ? "act_word_rule_show_key"
          : "act_word_rule_show_key_actor";
      if (MySPUtil.get<bool>(ruleShowKey) != true) {
        MySPUtil.set(ruleShowKey, true);
        showRuleDialog();
      }
    });
  }

  requestDetail(int? id) async {
    if (id == null) {
      return;
    }
    var data = await Api.post((client) => client.tacitPerformDetail(id))
        .catchError((e) {});
    if (data != null) {
      state.remainCount.value = data!.remainTimes ?? 3;
    }
  }

  void observe() {
    _subscription = App.eventBus.on<FreshEvent>().listen((event) {
      if (event.message.targetId != state.targetId.value) {
        return;
      }
      if (event.action == 0) {
        _resivedNewMessage(event.message);
      } else if (event.action == 1) {
        time = DateTime.now().millisecondsSinceEpoch;
        _resetShowTime();
        _loadMessage(time, forceFresh: true);
      }
    });

    _subscriptionEnd =
        App.eventBus.on<ActAndGuessFinishEvent>().listen((event) {
      ///阅卷
      showAnswerEndDialog(event.isCorrect, fromNotify: true);
    });
    _subscriptionRead =
        globalEvent().on<GroupMessageReadChangeEvent>().listen((event) async {
      if (event.targetId != state.targetId.value) {
        return;
      }
      App.engine?.getMessageByUId(event.messageUId!,
          callback: IRCIMIWGetMessageCallback(
              onSuccess: (message) async {
                if (message == null) {
                  return;
                }
                App.engine?.changeMessageSentStatus(
                    message!.messageId!, RCIMIWSentStatus.read);
                for (var item in state.messages) {
                  if (item.messageId == message.messageId) {
                    item.sentStatus = RCIMIWSentStatus.read;
                  }
                }
                state.messages.refresh();
              },
              onError: (_) {}));
    });
    _subscriptionOnlineStatus =
        globalEvent().on<OtherInActAndGuessPage>().listen((event) async {
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE_CALLBACK);
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    _subscriptionEnd.cancel();
    focusNode.removeListener(focusChange);
    focusNode.dispose();
    textController.removeListener(onTextChange);
    textController.dispose();
    scrollController.removeListener(onScroll);
    scrollController.dispose();
    _subscriptionRead?.cancel();
    _subscriptionOnlineStatus?.cancel();
    _audioRecorder.closeRecorder();
    _recordingSubscription?.cancel();
    MessageManager.syncStatusMessage(
        MessageManager.MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE,
        extData: {"inPage": false});

    stopAudio();
    WidgetsBinding.instance.removeObserver(this); // 移除监听
    super.dispose();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void _resivedNewMessage(RCIMIWMessage message) async {
    _calNeedShowTime([message], append: false);
    state.messages.insert(0, message);
    await Future.delayed(Duration(milliseconds: 1000));
    final code = await App.engine
        ?.sendGroupReadReceiptResponse(state.targetId.value, null, [message]);
    print("已读回执:${code}");
    _clearUnReadCount(
        message.sentTime ?? DateTime.now().millisecondsSinceEpoch);
  }

  _clearUnReadCount(int time) async {
    await App.engine?.clearUnreadCount(
        RCIMIWConversationType.group, state.targetId.value, null, time);
    await Future.delayed(const Duration(milliseconds: 500));
    globalStoreData.newPerformUnreadNum.value = 0;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // 应用进入后台（锁屏/Home键）
      stopAudio();
    }
  }

  @override
  stopAudio() async {
    super.stopAudio();
  }

  @override
  playAudio(String uri, RCIMIWMessage message) async {
    super.playAudio(uri, message);
    if (message.receivedStatus != RCIMIWReceivedStatus.listened) {
      message.receivedStatus = RCIMIWReceivedStatus.listened;
      App.engine?.changeMessageReceiveStatus(
          message.messageId!, RCIMIWReceivedStatus.listened);
      state.messages.refresh();
    }
  }

  void _loadMessage(int sendTime, {bool forceFresh = false}) {
    if (state.noHistory.value && !forceFresh) {
      _loadSelfServiceMessage(sendTime);
      return;
    }
    IRCIMIWGetMessagesCallback callback =
        IRCIMIWGetMessagesCallback(onSuccess: (List<RCIMIWMessage>? t) async {
      state.isLoaded.value = true;
      final size = (t != null) ? t.length : 0;
      if (size < 20) {
        state.noHistory.value = true;
      }
      if (forceFresh) {
        state.messages.clear();
      }
      if (t?.isNotEmpty == true) {
        _calNeedShowTime(t!);
        state.messages.addAll(t!);
        time = t!.last.sentTime!;
      }
      _isLoading = false;
      state.messages.refresh();

      if (t?.isNotEmpty == true) {
        final needReceipt = t
            ?.takeWhile((item) =>
                (item.direction == RCIMIWMessageDirection.receive &&
                    item.sentStatus != RCIMIWSentStatus.read))
            .toList();
        if (needReceipt?.isNotEmpty == true) {
          final code = await App.engine?.sendGroupReadReceiptResponse(
              state.targetId.value, null, needReceipt!);
        }
        _clearUnReadCount(sendTime);
      }
      if ((size < 20)) {
        //如果条数不足，去看服务器有没有数据
        _loadSelfServiceMessage(sendTime);
      }
    }, onError: (int? code) {
      print('获取历史消息 error：${code}');
      _isLoading = false;
    });
    App.engine
        ?.getMessages(
            RCIMIWConversationType.group,
            state.targetId.value,
            null,
            sendTime,
            RCIMIWTimeOrder.before,
            RCIMIWMessageOperationPolicy.localRemote,
            20,
            callback: callback)
        .then((v) {
      print('获取历史消息1：${v}');
    });
  }

  ///加载自己服务器的聊天数据
  _loadSelfServiceMessage(int sendTime) async {
    if (state.noHistoryForSelf.value) {
      return;
    }
    try {
      final list = await Api.post((client) => client.tacitPerformChatDetail(
          int.parse(state.targetId.value), sendTime, 20));
      final items = await _transSelfItems(list?.items);
      state.isLoaded.value = true;
      final size = items?.length ?? 0;
      if (size < 20) {
        state.noHistoryForSelf.value = true;
      }
      if (items?.isNotEmpty == true) {
        _calNeedShowTime(items!);
        state.messages.addAll(items!);
        time = items!.last.sentTime!;
      }
      _isLoading = false;
    } catch (e) {
      print(e);
    }
    ;
  }

  _transSelfItems(List<Items>? items) async {
    if (items?.isNotEmpty != true) {
      return null;
    }
    var list = <RCIMIWMessage>[];
    final myCode = userCenter.user?.code ?? "";
    final allIds = state.messages.map((e) => e.messageUId);
    for (var element in items!) {
      if (element.message_id != null && allIds.contains(element.message_id)) {
        continue;
      }
      final message = await element.toRongMessage(state.targetId.value, myCode);
      if (message != null) {
        list.add(message);
      }
    }
    print("装换消息1111");
    return list;
  }

  _intervalOffMinute(int time1, int time2) {
    return ((time1 / 60000).toInt() - (time2 / 60000).toInt());
  }

  var firstShowTime1 = 0;
  var lastShowTime1 = 0;

  _resetShowTime() {
    firstShowTime1 = 0;
    lastShowTime1 = 0;
  }

  _calNeedShowTime(List<RCIMIWMessage> messages, {bool append = true}) {
    ///接到消息列表尾部
    if (append) {
      if (lastShowTime1 == 0) {
        final first = messages.first;
        lastShowTime1 = first.sentTime ?? DateTime.now().millisecondsSinceEpoch;
      }
      var first = messages.first;
      for (var item in messages) {
        final time = item.sentTime;
        final preItem = first;
        first = item;
        if (time == null || item == preItem) {
          continue;
        }
        if (_intervalOffMinute(time, lastShowTime1).abs() < 2) {
          continue;
        }
        preItem.expansion ??= {};
        preItem.expansion!["needShowTime1"] = "true";
        lastShowTime1 = time;
        if (firstShowTime1 == 0) {
          firstShowTime1 =
              preItem.sentTime ?? DateTime.now().millisecondsSinceEpoch;
        }
      }
    } else {
      if (firstShowTime1 == 0) {
        final first = messages.first;
        firstShowTime1 =
            first.sentTime ?? DateTime.now().millisecondsSinceEpoch;
      }
      final reversMessage = messages.reversed.toList();
      for (var item in reversMessage) {
        final time = item.sentTime;
        if (time == null) {
          continue;
        }
        if (_intervalOffMinute(time, firstShowTime1).abs() < 2) {
          continue;
        }
        item.expansion ??= {};
        item.expansion!["needShowTime1"] = "true";
        firstShowTime1 = time;
      }
    }
  }

  ///答题
  showAnswerDialog() {
    if (state.remainCount.value <= 0) {
      return;
    }
    Get.dialog(
      Material(
        color: Colors.transparent,
        child: ActAnswerDialog((state.remainCount.value)),
      ),
      barrierDismissible: true,
      useSafeArea: false,
      transitionDuration: const Duration(milliseconds: 200),
      transitionCurve: Curves.easeIn,
      barrierColor: Get.theme.dialogTheme.backgroundColor,
    ).then((value) async {
      if (value is String && value.isNotEmpty) {
        requestAnswer(value);
      }
    });
  }

  requestAnswer(String answer) async {
    print("答题：${answer}");
    final startTime = DateTime.now().millisecondsSinceEpoch;
    final result = await Api.post((client) =>
            client.actAnswer(int.parse(state.targetId.value), answer))
        .catchError((e) {});
    if (result != null) {
      final delayTime =
          max(2000 - (DateTime.now().millisecondsSinceEpoch - startTime), 0);
      isAnswer = true;
      if (answer == state.actWords.value) {
        ///答对
        showAnswerFeedbackDialog('猜对咯');
        addResultMessage(answer);
        Future.delayed(Duration(milliseconds: delayTime), () {
          closeAnswerFeedbackDialog();
          state.remainCount.value--;
          showAnswerEndDialog(true);
        });
      } else {
        ///答错
        showAnswerFeedbackDialog('猜错咯');
        addResultMessage(answer);
        Future.delayed(Duration(milliseconds: delayTime), () {
          closeAnswerFeedbackDialog();
          state.remainCount.value--;
          if (state.remainCount.value <= 0) {
            showAnswerEndDialog(false);
          }
        });
      }
    } else {
      MyToastUtil.showFormalToast("网络出问题啦");
    }
  }

  addResultMessage(String word) async {
    final emj = {};
    emj["answer"] = word;
    emj["isCorrect"] = (word == state.actWords.value);
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
      RCIMIWConversationType.group,
      state.targetId.value,
      null,
      RCIMIWCustomMessagePolicy.normal,
      CUSTOM_MESSAGE_ANSWER,
      emj,
    );
    if (message == null) {
      return;
    }
    state.showEmojiPicker.value = false;
    message.pushOptions =
        RCIMIWMessagePushOptions.create(pushTitle: "你演我猜", pushContent: "【答题】");
    _realSendMessage(message);
  }

  showRuleDialog() {
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: ActWordRuleDialog(state.isActor.value),
      ),
    );
  }

  ///显示阅卷动画
  showAnswerEndDialog(bool correct, {bool fromNotify = false}) async {
    showPaintingGradingPapersDialog();
    if (!fromNotify) {
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_ACT_AND_GUESS_ANSWER,
          extData: {"correct": correct});
    }
    App.eventBus.fire(RefreshTacitEvent());
    App.eventBus.fire(PerformancePageRefreshEvent());
    await Future.delayed(const Duration(milliseconds: 3000));

    ssReportSSEEvent("tacit_perform_answer_suc",
        parameters: {"name": state.actWords.value});
    closePaintingGradingPapersDialog();
    final id = int.parse(state.targetId.value);

    ///显示结果页
    Get.offNamed(Routes.actAndGuessDetailResult, arguments: id);
  }

  createRoom() async {
    Get.dialog(ActCreateDialog(state.actWords.value, state.isActor.value),
        barrierDismissible: false, name: "ActCreateDialog");
    await Future.delayed(const Duration(milliseconds: 2000));
    if (Get.isDialogOpen == true &&
        Get.rawRoute?.settings.name == 'ActCreateDialog') {
      Get.back();
    }
  }

  initPlayer() async {
    mAudioPlayer ??= FlutterSoundPlayer();
    await mAudioPlayer!.openPlayer();
  }

// 初始化录音器
  void _initAudioRecorder() async {
    _audioRecorder = FlutterSoundRecorder();
    await _audioRecorder.openRecorder();
    // Codec.values.forEach((code) async {
    //   final surpport = await _audioRecorder.isEncoderSupported(code);
    //   print("支持编码格式：${code.name}   ${surpport}");
    // });

    _recordingSubscription = _audioRecorder.onProgress?.listen((event) {
      ///录音时长最多1分钟
      if (event.duration.inMilliseconds > 60000) {
        stopAudioRecord();
      }
    });
    await _audioRecorder.setSubscriptionDuration(
      const Duration(milliseconds: 100), // 100 ms
    );
  }

  void focusChange() {
    if (focusNode.hasFocus && state.showEmojiPicker.value) {
      state.showEmojiPicker.value = !state.showEmojiPicker.value;
    }
  }

//  加载emoj
  void _loadEmoj() async {
    Api.post((client) {
      return state.isActor.value
          ? client.requestActorEmojResult()
          : client.requestEmojResult();
    }).then((result) {
      final items = <Map>[];
      result?.items?.forEach((item) {
        if (item.emojis?.isNotEmpty == true) {
          items.addAll(item!.emojis!.map((it) {
            // final map = ;
            return {"image": it.image ?? "", "name": it.name ?? ""};
          }));
        }
      });
      state.emojis.value = items;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  var startTime = 0;

  ///录音
  startAudioRecord() async {
    final result = await PermissionUtil.hasPermission(Permission.microphone);
    if (!result) {
      _requestMicPermission();
      return;
    }
    state.showAudioRecord.value = true; // 显示录音UI
    final codec = Codec.aacADTS;
    try {
      final tempDir = await getTemporaryDirectory();
      _currentAudioPath =
          '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.aac';
      print("路劲:${_currentAudioPath}");
      await _audioRecorder.startRecorder(
        toFile: _currentAudioPath,
        codec: codec,
      );
      startTime = DateTime.now().millisecondsSinceEpoch;
    } catch (e) {
      //Codec not supported.
      print("录音失败：${e}");
      MyToastUtil.showFormalToast('录音启动失败 :  $e');
    }
  }

  stopAudioRecord() async {
    if (!state.showAudioRecord.value) {
      return;
    }
    state.showAudioRecord.value = false;
    final cancel = audioRecordLogic.cancelAction.value;
    audioRecordLogic.cancelAction.value = false;
    try {
      final seconds =
          ((DateTime.now().millisecondsSinceEpoch - startTime) / 1000).toInt();
      startTime = 0;
      await _audioRecorder.stopRecorder();
      if (cancel) {
        return;
      }
      // 检查有效时长（示例：至少1秒）
      final file = File(_currentAudioPath);
      if (await file.length() == 0) {
        MyToastUtil.showFormalToast('录音时间太短');
        return;
      }
      addAudioMessage(_currentAudioPath, seconds); // 发送语音消息
    } catch (e) {
      MyToastUtil.showFormalToast('录音保存失败');
    }
  }

  void sendImgMessage(String path) async {
    RCIMIWImageMessage? message = await App.engine?.createImageMessage(
      RCIMIWConversationType.group,
      state.targetId.value,
      null,
      path,
    );

    if (message == null) {
      return;
    }
    message.pushOptions =
        RCIMIWMessagePushOptions.create(pushTitle: "你演我猜", pushContent: "【图片】");
    _realSendMessage(message);
  }

  void addEmoji(Map emoji) async {
    final emj = {};
    emj["emoji"] = emoji["image"];
    emj["name"] = emoji["name"];
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
      RCIMIWConversationType.group,
      state.targetId.value,
      null,
      RCIMIWCustomMessagePolicy.normal,
      EMOJI_MESSAGE,
      emj,
    );
    if (message == null) {
      return;
    }
    state.showEmojiPicker.value = false;
    message.pushOptions = RCIMIWMessagePushOptions.create(
        pushTitle: "你演我猜", pushContent: "【表情包】");
    _realSendMessage(message);
  }

  ///创建语音消息
  void addAudioMessage(String path, int duration) async {
    RCIMIWVoiceMessage? message = await App.engine?.createVoiceMessage(
      RCIMIWConversationType.group,
      state.targetId.value,
      null,
      path,
      duration,
    );
    if (message == null) {
      return;
    }
    message.pushOptions =
        RCIMIWMessagePushOptions.create(pushTitle: "你演我猜", pushContent: "【语音】");
    _realSendMessage(message);
  }

  void toggleEmojiPicker() {
    state.showEmojiPicker.value = !state.showEmojiPicker.value;
    if (state.showEmojiPicker.value) {
      state.inputTypeKeyboard.value = true;
      focusNode.unfocus();
    } else {
      focusNode.requestFocus();
    }
  }

  void handleSendMessage(String text) {
    if (text.isNotEmpty) {
      sendMessage(text);
      textController.clear();
    }
  }

  void sendMessage(String word) async {
    if (state.isActor.value && word.contains(state.actWords.value)) {
      MyToastUtil.showFormalToast("爆词啦，发送失败，请重新描述吧~");
      return;
    }
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.group,
      state.targetId.value,
      null,
      word,
    );
    if (message == null) {
      return;
    }
    message.pushOptions =
        RCIMIWMessagePushOptions.create(pushTitle: "你演我猜", pushContent: word);

    _realSendMessage(message);
  }

  /// 真实发送消息的地方
  void _realSendMessage(RCIMIWMessage message) async {
    if (userCenter.blackOther.value) {
      MyToastUtil.showFormalToast("你已把ta拉黑，把ta从小黑屋\n放出来才能发送消息哦");
      return;
    }

    int? code = -1;
    if (message.messageType == RCIMIWMessageType.text) {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
          }));
    } else if (message.messageType == RCIMIWMessageType.image) {
      code = await App.engine?.sendMediaMessage(message as RCIMIWMediaMessage,
          listener: RCIMIWSendMediaMessageListener(
              onMediaMessageSaved: (msg) {
                _onMessageSaved(msg);
              },
              onMediaMessageSending: (msg, pro) {},
              onSendingMediaMessageCanceled: (msg) {},
              onMediaMessageSent: (int? code, RCIMIWMediaMessage? result) {
                _handleSendResult(code, result);
                if (code == 0 && result != null) {
                  final item = state.messages.firstWhereOrNull(
                      (item) => (item.messageId == result?.messageId));
                  if (item != null) {
                    item.sentStatus = result!.sentStatus;
                    state.messages.refresh();
                  }
                }
              }));
    } else if (message.messageType == RCIMIWMessageType.custom) {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
            final resu = result as RCIMIWCustomMessage;
            if (code == 0) {}
          }));
    } else if (message.messageType == RCIMIWMessageType.voice) {
      code = await App.engine?.sendMediaMessage(message as RCIMIWMediaMessage,
          listener: RCIMIWSendMediaMessageListener(
              onMediaMessageSaved: (msg) {
                AudioPlayerUtil.play("audio/performance/performance_send.mp3");
                _onMessageSaved(msg);
              },
              onMediaMessageSending: (msg, pro) {},
              onSendingMediaMessageCanceled: (msg) {},
              onMediaMessageSent: (int? code, RCIMIWMediaMessage? result) {
                _handleSendResult(code, result);
                if (code == 0 && result != null) {
                  final item = state.messages.firstWhereOrNull(
                      (item) => (item.messageId == result?.messageId));
                  if (item != null) {
                    item.sentStatus = result!.sentStatus;
                    state.messages.refresh();
                  }
                }
              }));
    }
    if (code != 0) {
      MyToastUtil.showFormalToast("消息发送失败");
    }
  }

  _onMessageSaved(RCIMIWMessage? message) {
    if (message == null) {
      return;
    }
    _calNeedShowTime([message], append: false);
    state.messages.insert(0, message);
    scrollController.jumpTo(0);
    print("发送消息:${jsonEncode(message)}");
  }

  _handleSendResult(int? code, RCIMIWMessage? result) {
    if (code == 405) {
      MyToastUtil.showFormalToast("ta把你拉黑了，先让他把你\n从小黑屋放出来吧~");
      state.messages.removeWhere((msg) => (msg.messageId == result?.messageId));
      App.engine?.deleteLocalMessages([result!]);
      return;
    }
    if (result != null) {
      App.engine?.sendGroupReadReceiptRequest(result,
          callback: IRCIMIWSendGroupReadReceiptRequestCallback(
              onGroupReadReceiptRequestSent:
                  (int? code, RCIMIWMessage? message) {}));
    }
  }

  _requestMicPermission() async {
    Permission permission = Permission.microphone;

    showPublicPermissionDialog(
        Get.context!, '“Mika”获取你的麦克风权限以用于哔哔语音消息', '', '', false, () {}, () {});

    int startTime = DateTime.now().millisecondsSinceEpoch;
    final isGranted = await PermissionUtil.invokePermission(permission);
    if (isGranted) {
      closePublicPermissionDialog();
    } else {
      if ((DateTime.now().millisecondsSinceEpoch - startTime) < 500) {
        showPublicPermissionDialog(
            Get.context!, '“Mika”获取你的麦克风权限以用于哔哔语音消息', '不允许', '去设置', true, () {
          closePublicPermissionDialog();
        }, () {
          if (Platform.isIOS) {
            SettingManager.openAppSettings();
          } else if (Platform.isAndroid) {
            openAppSettings();
          }
          closePublicPermissionDialog();
        });
      } else {
        closePublicPermissionDialog();
        MyToastUtil.showFormalToast('获取权限失败辣~');
      }
    }
  }

  onScroll() {
    final distanceToTop = (scrollController.position.maxScrollExtent -
        scrollController.position.pixels);
    if (!_isLoading && !state.noHistory.value && distanceToTop <= 50) {
      _isLoading = true;
      _loadMessage(time);
    }
    if (distanceToTop > 20) {
      if (state.toolBarAlpha.value != 1) {
        state.toolBarAlpha.value = 1;
      }
    } else if (state.toolBarAlpha.value != 0) {
      state.toolBarAlpha.value = 0;
    }
  }

  hideKeyboard() {
    focusNode.unfocus();
    if (state.showEmojiPicker.value) {
      state.showEmojiPicker.value = false;
    }
  }

  onTextChange() {
    final text = textController.text;
    state.canSend.value = text?.isNotEmpty == true;
  }
}
