import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/task_utils.dart';
import 'package:mika/view/common/photo_data.dart';
import 'package:mika/view/contact/data/message_wrapper.dart';
import 'package:mika/view/contact/data/widget/chat_auto_destroy_burn_dialog.dart';
import 'package:mika/view/widgets/audio_record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
import 'package:rongcloud_im_wrapper_plugin/src/rongcloud_im_converter.dart';

import '../../app.dart';
import '../../core/audio/audio_player_util.dart';
import '../../core/permission/permission_util.dart';
import '../../dialog/public_dialog.dart';
import '../../event/message_event.dart';
import '../../main.dart';
import '../../utils/channel/method_channel_util.dart';
import '../../utils/text_input_limit.dart';
import 'contact_state.dart';
import 'data/chat_items/message_type.dart';
import 'data/widget/chat_handle_dialog.dart';
import 'data/widget/chat_report_dialog.dart';

openChat({
  dynamic parameters,
}) {
  final today = DateFormat("yyyy-MM-dd").format(DateTime.now());
  var timeDate = MySPUtil.get<String>("day_info_show_time");
  if (timeDate == today) {
    Get.toNamed(Routes.contact,
        preventDuplicates: false, parameters: parameters);
    return;
  }
  MySPUtil.set("day_info_show_time", today);
  Get.toNamed(Routes.contactDayInfoPage)?.then((_) {
    Get.toNamed(Routes.contact,
        preventDuplicates: false, parameters: parameters);
  });
}

//聊天界面逻辑处理
class ContactLogic extends GetxController with WidgetsBindingObserver {
  final ContactState state = ContactState();

  late FocusNode focusNode;

  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  UserManager userCenter = Get.find<UserManager>();
  AudioRecordLogic audioRecordLogic = AudioRecordLogic();
  int requestTime = DateTime.now().millisecondsSinceEpoch;
  bool _isLoading = false;

// 添加以下成员变量
  late String _currentAudioPath;
  late FlutterSoundRecorder _audioRecorder;
  FlutterSoundPlayer? _mPlayer;

  //两分钟内聊天不显示时间
  static const _message_interval_time = 2 * 60 * 1000;
  late StreamSubscription<FreshEvent> _subscription;
  late StreamSubscription<MessageReadChangeEvent> _subscriptionRead;
  StreamSubscription<RecordingDisposition>? _recordingSubscription;
  var targetCode = "";
  final emptyWords = [
    "发消息的技能CD还没冷却好吗？",
    "打字功能没坏吧？发条消息联系ta",
    "不要让对话框空空荡荡的呀",
    "禁止不发消息的冷暴力QAQ",
    "发个\"在吗?\"看ta几秒回！",
    "给ta发条消息，证明你还在地球",
    "被冷落的聊天框在线求关注",
    "歪？发条消息证明你还在",
    "等消息出现，等到花儿都谢了",
    "据说爱发消息的人会暴富O.O",
  ];
  var isOpenAutoDestroy = false;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this); // 注册监听
    print("聊天界面 onInit");
    ssReportSSEEvent("bibi_im");
    focusNode = FocusNode();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.emptyWord.value = emptyWords.random();
    state.receiveMsg.value = Get.parameters['msg'] ?? "";
    state.todayString.value =
        DateTime.now().formatDateTime(partten: "yyyy-MM-dd");
    targetCode = userCenter.user?.other_user?.code ?? "";
    _subscription = App.eventBus.on<FreshEvent>().listen((event) {
      if (event.message.targetId != targetCode) {
        return;
      }
      log("聊天界面新消息");

      if (event.action == 0) {
        _resivedNewMessage(event.message);
      } else if (event.action == 1) {
        ///消息非法，拦截
        requestTime = DateTime.now().millisecondsSinceEpoch;
        _resetShowTime();
        _loadMessage(requestTime, forceFresh: true);
      }
    });
    focusNode.addListener(focusChange);
    textController.addListener(onTextChange);
    scrollController.addListener(onScroll);
    _loadEmoj();

    if (state.receiveMsg.value != '') {
      Future.delayed(const Duration(seconds: 1), () {
        sendMessage(state.receiveMsg.value);
      });
    }
    _subscriptionRead =
        globalEvent().on<MessageReadChangeEvent>().listen((event) {
      ///消息已读回执，刷新已读状态
      if (event.targetId != targetCode) {
        return;
      }
      for (var item in state.messageGroups) {
        for (var message in item.messageList) {
          if (message.message.sentStatus != RCIMIWSentStatus.read) {
            message.message.sentStatus = RCIMIWSentStatus.read;
          }
        }
      }
      state.messageGroups.refresh();
    });

    _initAudioRecorder();
    initPlayer();
    App.engine?.onRemoteMessageRecalled = onMessageRecall;

    needShowDayInfo();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showAutoDestroyBurn().then((_) {
        requestNotifyPermission();
      });
    });

    _forceAddTodayMessageGroup();
    // destroyMessage();
    _loadMessage(requestTime, forceFresh: true);
  }

  _forceAddTodayMessageGroup() {
    if (state.messageGroupMap.containsKey(state.todayString.value)) {
      return;
    }

    ///默认必然添加今天
    final messageGroup = MessageGroup(DateTime.now().millisecondsSinceEpoch);
    state.messageGroupMap[messageGroup.date] = messageGroup;
    print("添加111：${messageGroup.date}");
    state.messageGroups.add(messageGroup);
  }

  scrollToLastReadPosition() {
    final unReadCount = state.unReadCount;
    // scrollController.animateTo(offset, duration: duration, curve: curve)
  }

  backPress() {
    print("contact_logic_backpress");
    final autoDestroyTime =
        Get.find<UserManager>().user?.mika?.auto_destroy_time ?? 0;
    if (autoDestroyTime <= 0) {
      Get.back();
      return;
    }
    _showAutoDestroyBurn(isOut: true).then((_) {
      Get.back();
    });
    destroyMessage();
  }

  ///显示阅后即焚动画
  Future _showAutoDestroyBurn({bool isOut = false}) {
    final autoDestroyTime =
        Get.find<UserManager>().user?.mika?.auto_destroy_time ?? 0;
    if (autoDestroyTime <= 0) {
      return Future.value();
    }

    print("contact_logic__showAutoDestroyBurn");
    return Get.dialog(AutoDestroyBurnDialog(isOut: isOut),
        barrierColor: ColorUtil.color_dialog_bg,
        barrierDismissible: false,
        useSafeArea: false);
  }

  ///根据阅后即焚时间删除消息后再获取数据
  destroyMessage() {
    print("销毁消息");
    final autoDestroyTime =
        Get.find<UserManager>().user?.mika?.auto_destroy_time ?? 0;
    if (autoDestroyTime <= 0) {
      _loadMessage(requestTime, forceFresh: true);
      return;
    }
    _deleteMessage(autoDestroyTime, (bool success) {
      requestTime = DateTime.now().millisecondsSinceEpoch;
      _resetShowTime();
      _loadMessage(requestTime, forceFresh: true);
    });
  }

  needShowDayInfo() {
    // final today = DateFormat("yyyy-MM-dd").format(DateTime.now());
    // var timeDate = MySPUtil.get<String>("day_info_show_time");
    // if (timeDate == today) {
    //   return;
    // }
    // MySPUtil.set("day_info_show_time", today);
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   Get.toNamed(Routes.contactDayInfoPage);
    // });
  }

  ///显示图片详情
  showImageDetail(RCIMIWMessage msg) {
    final imgList = <PhotoData>[];
    var index = 0;
    for (var group in state.messageGroups.value) {
      for (var item in group.messageList) {
        if (item.message.messageId == msg.messageId) {
          index = imgList.length;
        }
        if (item.message.messageType == RCIMIWMessageType.image) {
          final imgMsg = item.message as RCIMIWImageMessage;
          if (imgMsg.remote?.isNotEmpty == true) {
            imgList.add(PhotoData(url: imgMsg.remote));
            continue;
          }
          if (imgMsg.local?.isNotEmpty == true) {
            imgList.add(PhotoData(path: imgMsg.local));
            continue;
          }
        } else if (item.message.messageType == RCIMIWMessageType.custom &&
            (item.message as RCIMIWCustomMessage).identifier == EMOJI_MESSAGE) {
          ///表情包
          imgList.add(PhotoData(
              url: (item.message as RCIMIWCustomMessage).fields?["emoji"]));
        }
      }
    }
    final map = <String, dynamic>{};
    map["data"] = imgList;
    map["index"] = index;
    map["requestTime"] = requestTime;
    Get.toNamed(Routes.photoViewNew, arguments: map);
  }

  ///撤回消息
  onMessageRecall(RCIMIWMessage? message) {
    print("对方消息撤回");
    if (message is RCIMIWRecallNotificationMessage) {
      updateRecallMessage(message);
    }
  }

  requestNotifyPermission() async {
    final hasNotifyPermission =
        await PermissionUtil.hasPermission(Permission.notification);
    state.hasNotificationPermission.value = hasNotifyPermission;

    final today = DateFormat("yyyy-MM-dd").format(DateTime.now());
    var timeDate = MySPUtil.get<String>("notification_enter_show_time");
    if (timeDate == null || timeDate.isEmpty) {
      timeDate = today;
      MySPUtil.set("notification_enter_show_time", today);
    }else if (today != timeDate) {
      MySPUtil.set("notification_enter_show_time", today);
      state.canShowNotificationPermission.value = true;
    }

    if (!hasNotifyPermission) {
      final isRequest =
          MySPUtil.get<bool>("is_request_notify_in_contact") ?? false;
      if (isRequest) {
        return;
      }
      MySPUtil.set("is_request_notify_in_contact", true);
      requestNotificationPermission(first: true);
    }
  }

  initPlayer() async {
    _mPlayer ??= FlutterSoundPlayer();
    await _mPlayer!.openPlayer();
  }

  deleteMessage(bool all, Function(bool success)? callback) {
    if (all) {
      App.engine?.clearMessages(RCIMIWConversationType.private, targetCode,
          null, 0, RCIMIWMessageOperationPolicy.local, callback:
              IRCIMIWClearMessagesCallback(onMessagesCleared: (int? code) {
                if (code==0) {
                  requestTime = DateTime.now().millisecondsSinceEpoch;
                  _resetShowTime();
                  _loadMessage(requestTime, forceFresh: true);
                  callback?.call(true);
                }else{
                  callback?.call(false);
                }

      }));
    } else {
      var timeLine = 0;
      if (!all) {
        final lastTime = state.messageGroups.firstOrNull?.messageList
                ?.lastOrNull?.message.sentTime ??
            0;
        final date = DateTime.fromMillisecondsSinceEpoch(lastTime).clearTime();
        timeLine = date.millisecondsSinceEpoch;
      }
      _deleteMessage(timeLine, (bool success) {
        requestTime = DateTime.now().millisecondsSinceEpoch;
        _resetShowTime();
        _loadMessage(requestTime, forceFresh: true);
        callback?.call(success);
      });
    }
  }

  ///循环删除某时间后的所有消息
  _deleteMessage(int time, Function(bool success)? callback) {
    App.engine
        ?.getMessages(RCIMIWConversationType.private, targetCode, null, time,
            RCIMIWTimeOrder.after, RCIMIWMessageOperationPolicy.localRemote, 20,
            callback:
                IRCIMIWGetMessagesCallback(onSuccess: (List<RCIMIWMessage>? t) {
              final isOver = (t?.length ?? 0) != 20;
              if ((t?.length ?? 0) > 0) {
                App.engine?.deleteMessages(
                    RCIMIWConversationType.private, targetCode, null, t!,
                    callback: IRCIMIWDeleteMessagesCallback(onMessagesDeleted:
                        (int? code, List<RCIMIWMessage>? messages) {
                  if (!isOver) {
                    _deleteMessage(time, callback);
                  } else {
                    callback?.call(true);
                  }
                }));
              } else {
                callback?.call(true);
              }
            }, onError: (e) {
              callback?.call(false);
            }))
        .then((v) {

    });
  }

  // 初始化录音器
  void _initAudioRecorder() async {
    _audioRecorder = FlutterSoundRecorder();
    await _audioRecorder.openRecorder();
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // 应用进入后台（锁屏/Home键）
      stopAudio();
    }
  }

  @override
  void onReady() {
    globalStoreData.redPoint.unReadChatCount.value = 0;
    AdUtil.appIconBadgeNumber(0).then((_) {});
    super.onReady();
  }

  @override
  void dispose() {
    print("聊天界面 dispose");

    super.dispose();
  }

  @override
  void onClose() {
    print("聊天界面 onClose");
    _subscription.cancel();
    focusNode.removeListener(focusChange);
    textController.dispose();
    scrollController.removeListener(onScroll);
    _subscriptionRead?.cancel();
    _audioRecorder.closeRecorder();
    _mPlayer?.closePlayer();
    _mPlayer = null;
    _recordingSubscription?.cancel();
    stopAudio();
    WidgetsBinding.instance.removeObserver(this); // 移除监听
    App.engine?.onRemoteMessageRecalled = null;
    super.onClose();
  }

  requestNotificationPermission({bool first = false}) async {
    showPublicPermissionDialog(
        Get.context!, '“Mika”获取你的通知权限以用于哔哔消息提示', '', '', false, () {}, () {});
    final startTime = DateTime.now().millisecondsSinceEpoch;
    final result = await PermissionUtil.invokePermission(
      Permission.notification,
    );
    final duration = DateTime.now().millisecondsSinceEpoch - startTime;
    if (!result && duration < 500) {
      closePublicPermissionDialog();
      await Future.delayed(const Duration(milliseconds: 200));
      showPublicPermissionDialog(
          Get.context!, '“Mika”获取你的通知权限以用于哔哔消息提示', '不允许', '去设置', true, () {
        closePublicPermissionDialog();
      }, () {
        if (Platform.isIOS) {
          SettingManager.openAppSettings();
        }
        if (Platform.isAndroid) {
          openAppSettings();
        }
        closePublicPermissionDialog();
        destroyMessage();
      });

      Future.delayed(const Duration(seconds: 1), () {
        state.canShowNotificationPermission.value = false;
      });
    } else {
      closePublicPermissionDialog();
      state.hasNotificationPermission.value = true;
    }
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
      //四舍五入
      final seconds =
          ((DateTime.now().millisecondsSinceEpoch - startTime) / 1000)
              .round()
              .toInt();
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

  stopAudio() async {
    state.audioPlayMessageId.value = "";
    if (_mPlayer?.isPlaying == true) {
      await _mPlayer!.stopPlayer();
    }
  }

  playAudio(RCIMIWVoiceMessage message, Function() end) async {
    await stopAudio();
    if (message.receivedStatus != RCIMIWReceivedStatus.listened) {
      message.receivedStatus = RCIMIWReceivedStatus.listened;
      App.engine?.changeMessageReceiveStatus(
          message.messageId!, RCIMIWReceivedStatus.listened);
      state.messageGroups.refresh();
    }
    if (message.local?.isNotEmpty == true) {
      await _mPlayer!.startPlayer(
          fromURI: message.local,
          codec: Codec.aacADTS,
          whenFinished: () {
            state.audioPlayMessageId.value = "";
          });
      state.audioPlayMessageId.value = message.messageUId ?? "";
      return;
    }
    if (message.remote?.isNotEmpty == true) {
      await _mPlayer!.startPlayer(
          fromURI: message.remote,
          codec: Codec.aacADTS,
          whenFinished: () {
            state.audioPlayMessageId.value = "";
          });
      state.audioPlayMessageId.value = message.messageUId ?? "";
      return;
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
          destroyMessage();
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
    print("${scrollController.position.pixels}");
    if (!_isLoading && !state.noHistory.value && distanceToTop <= 50) {
      _isLoading = true;
      _loadMessage(requestTime);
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

  _clearReadCount(int time) async {
    await App.engine?.clearUnreadCount(
        RCIMIWConversationType.private, targetCode, null, time);
    Future.delayed(const Duration(milliseconds: 500), () {
      globalStoreData.redPoint.unReadChatCount.value = 0;
      AdUtil.appIconBadgeNumber(0).then((_) {}).catchError((e) {});
    });
  }

  void _loadMessage(int sendTime, {bool forceFresh = false}) {
    if (state.noHistory.value && !forceFresh) {
      return;
    }
    IRCIMIWGetMessagesCallback callback =
        IRCIMIWGetMessagesCallback(onSuccess: (List<RCIMIWMessage>? t) async {
      print('获取历史消息：${t?.length}');
      state.isLoaded.value = true;
      final size = (t != null) ? t.length : 0;
      if (size < 20) {
        state.noHistory.value = true;
      }
      if (forceFresh) {
        state.messageGroups.clear();
        state.messageGroupMap.clear();
        _forceAddTodayMessageGroup();
      }
      if (t?.isNotEmpty == true) {
        _calNeedShowTime(t!);
        _transMessage(t!);
        requestTime = t!.last.sentTime!;
      }
      _isLoading = false;
      if (forceFresh) {
        final firstMessage = t?.firstOrNull;
        if (firstMessage != null) {
          final code = await App.engine?.sendPrivateReadReceiptMessage(
              targetCode,
              null,
              firstMessage.sentTime ?? DateTime.now().millisecondsSinceEpoch);
          if (code == 0) {
            _clearReadCount(sendTime);
          }
        }
      }
    }, onError: (int? code) {
      print('获取历史消息 error：${code}');
      _isLoading = false;
    });
    App.engine
        ?.getMessages(
            RCIMIWConversationType.private,
            targetCode,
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

  List<MessageWrapper> _transMessage(List<RCIMIWMessage> list) {
    final result = <MessageWrapper>[];
    for (var item in list) {
      addMessage(item, needPost: false, append: true);
    }
    state.messageGroups.refresh();
    return result;
  }

  RCIMIWMessage? _referenceMessage(RCIMIWMessage item) {
    final extra = item.extra;
    RCIMIWMessage? referenceMsg;
    if (extra != null) {
      final reference = jsonDecode(extra)["reference"];
      if (reference != null) {
        referenceMsg =
            RCIMConverter.convertMessage(Map<String, dynamic>.from(reference));
      }
    }
    return referenceMsg;
  }

  addMessage(RCIMIWMessage message,
      {bool needPost = true, bool append = false}) {
    final item =
        MessageWrapper(message, referenceMessage: _referenceMessage(message));
    final date = message.formatSendTime();
    if (!state.messageGroupMap.containsKey(date)) {
      final element = MessageGroup(message.sentTime!);

      print("添加222：${element.date}  ${date}");
      state.messageGroupMap[date] = element;
      state.messageGroups.add(element);
    }
    state.messageGroupMap[date]!.putMessage(item, append: append);
    if (needPost) {
      state.messageGroups.refresh();
    }
  }

  var firstShowTime1 = 0;
  var lastShowTime1 = 0;

  _resetShowTime() {
    firstShowTime1 = 0;
    lastShowTime1 = 0;
  }

  _intervalOffMinute(int time1, int time2) {
    return ((time1 / 60000).toInt() - (time2 / 60000).toInt());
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

  void _resivedNewMessage(RCIMIWMessage message) async {
    log("新消息");
    _calNeedShowTime([message], append: false);
    addMessage(message);
    await App.engine?.sendPrivateReadReceiptMessage(targetCode, null,
        message.sentTime ?? DateTime.now().millisecondsSinceEpoch);

    _clearReadCount(message.sentTime ?? DateTime.now().millisecondsSinceEpoch);
  }

  void handleSendMessage(String text) {
    if (text.isNotEmpty) {
      sendMessage(text);
      textController.clear();
    }
  }

  void toggleEmojiPicker() {
    state.showEmojiPicker.value = !state.showEmojiPicker.value;
    if (state.showEmojiPicker.value) {
      focusNode.unfocus();
      state.inputTypeKeyboard.value = true;
    } else {
      focusNode.requestFocus();
    }
  }

  void focusChange() {
    if (focusNode.hasFocus && state.showEmojiPicker.value) {
      state.showEmojiPicker.value = !state.showEmojiPicker.value;
    }
  }

  ///消息长按处理
  handleMessage(RCIMIWMessage message) {
    if (message.messageType == RCIMIWMessageType.recall) {
      return;
    }
    Get.dialog(
      barrierDismissible: true,
      barrierColor: ColorUtil.color_dialog_bg,
      PopScope(
          child: Container(
              alignment: Alignment.bottomCenter,
              child: HandleWidget(
                message,
                (String action) {
                  Get.back();
                  print("操作P:${action}");
                  switch (action) {
                    case "copy":
                      if (message is RCIMIWTextMessage) {
                        Clipboard.setData(
                            ClipboardData(text: message.text ?? ""));
                        MyToastUtil.showFormalToast("复制成功");
                      }
                      break;
                    case "delete":
                      App.engine?.deleteMessages(RCIMIWConversationType.private,
                          targetCode, null, [message], callback:
                              IRCIMIWDeleteMessagesCallback(onMessagesDeleted:
                                  (int? code, List<RCIMIWMessage>? messages) {
                        if (code == 0) {
                          final date = message.formatSendTime();
                          state.messageGroupMap[date]?.messageList.removeWhere(
                              (item) =>
                                  item.message.messageId == message.messageId);
                          state.messageGroups.refresh();
                          MyToastUtil.showFormalToast("删除成功");
                        }
                      }));
                      break;

                    case "revoke":
                      final time = DateTime.now().millisecondsSinceEpoch -
                          (message.sentTime ?? 0);
                      if (time > const Duration(minutes: 2).inMilliseconds) {
                        MyToastUtil.showFormalToast("已超时，撤回失败啦");
                        return;
                      }
                      App.engine?.recallMessage(message, callback:
                          IRCIMIWRecallMessageCallback(onMessageRecalled:
                              (int? code, RCIMIWMessage? message) {
                        if (code == 0 &&
                            message is RCIMIWRecallNotificationMessage) {
                          updateRecallMessage(message);
                        } else {
                          MyToastUtil.showFormalToast("撤回失败");
                        }
                      }));
                      break;
                    case "quote":
                      state.quoteMessage.value = message;
                      final name =
                          (message.direction == RCIMIWMessageDirection.send)
                              ? (userCenter?.user?.name ?? "")
                              : (userCenter?.user?.other_user?.name ?? "");
                      if (message is RCIMIWTextMessage) {
                        state.quoteMessageText.value =
                            "${name}：${message.text ?? ""}";
                      } else if (message is RCIMIWImageMessage ||
                          (message is RCIMIWCustomMessage &&
                              message.identifier == EMOJI_MESSAGE)) {
                        state.quoteMessageText.value = "${name}：[图片]";
                      } else if (message is RCIMIWVoiceMessage) {
                        state.quoteMessageText.value = "${name}：语音";
                      }
                      break;
                  }
                },
              ))),
    );
  }

  ///消息撤回
  void updateRecallMessage(RCIMIWRecallNotificationMessage message) {
    for (var groups in state.messageGroups) {
      final index = groups.messageList
          .indexWhere((item) => item.message.messageId == message!.messageId);

      print("撤回消息:${index}");
      if (index >= 0) {
        groups.messageList.removeAt(index);
        groups.messageList.insert(index, MessageWrapper(message));
        state.messageGroups.refresh();
        break;
      }
    }
  }

  showReportDialog(BuildContext context) {
    final lastAutoDestroy =
        (Get.find<UserManager>().user?.mika?.auto_destroy_time ?? 0) > 0;
    Get.bottomSheet(
      enableDrag: false,
      const PopScope(
        canPop: true,
        child: ChatReportDialog(),
      ),
    ).then((v) {
      final isOpenAutoDestroy =
          (Get.find<UserManager>().user?.mika?.auto_destroy_time ?? 0) > 0;
      if (isOpenAutoDestroy && isOpenAutoDestroy != lastAutoDestroy) {
        ///阅后即焚状态改变了
        _showAutoDestroyBurn();
      }
    });
  }

  void addEmoji(Map emoji) async {
    final emj = {};
    emj["emoji"] = emoji["image"];
    emj["name"] = emoji["name"];
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      RCIMIWCustomMessagePolicy.normal,
      EMOJI_MESSAGE,
      emj,
    );
    if (message == null) {
      return;
    }
    message.pushOptions = RCIMIWMessagePushOptions.create(
        pushTitle: "Ta给你发了一个表情", pushContent: "【表情】");
    state.showEmojiPicker.value = false;
    _realSendMessage(message);
  }

  ///创建语音消息
  void addAudioMessage(String path, int duration) async {
    RCIMIWVoiceMessage? message = await App.engine?.createVoiceMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      path,
      duration,
    );
    if (message == null) {
      return;
    }
    message.pushOptions = RCIMIWMessagePushOptions.create(
        pushTitle: "Ta给你发了一段语音", pushContent: "【语音】");

    _realSendMessage(message);
  }

  void sendMessage(String word) async {
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      word,
    );
    if (message == null) {
      return;
    }
    _realSendMessage(message);
  }

  /// 真实发送消息的地方
  void _realSendMessage(RCIMIWMessage message) async {
    if (userCenter.blackOther.value) {
      MyToastUtil.showFormalToast("你已把ta拉黑，把ta从小黑屋\n放出来才能发送消息哦");
      return;
    }
    reportEvent("bibi");

    finishTask("chat");
    int? code = -1;

    if (state.quoteMessage.value != null) {
      final json = state.quoteMessage.value!.toJson();

      ///这儿去除掉引用里边的额外字段，主要是放置循环引用，导致消息体过大
      json.remove("extra");
      message.extra = jsonEncode({"reference": json});
    }

    if (message.messageType == RCIMIWMessageType.text) {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
          }));
      log('发送文字消息:${code}');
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
              }));
      log('发送媒体消息:${code}');
    } else if (message.messageType == RCIMIWMessageType.custom) {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
            final resu = result as RCIMIWCustomMessage;
            if (code == 0) {
              ssReportSSEEvent("bibi_emoji_over", parameters: {
                "emoji_name": resu.fields?["name"] ?? "",
                "role": userCenter.user?.mika?.inviter == true ? "咪" : "龟"
              });
            }
          }));
      log('发送自定义消息:${code}');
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
              }));
      log('发送媒体消息:${code}');
    } else {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
          }));
    }
    if (code != 0) {
      MyToastUtil.showFormalToast("消息发送失败");
    } else {}
  }

  _onMessageSaved(RCIMIWMessage? message) {
    state.quoteMessage.value = null;
    state.quoteMessageText.value = "";
    if (message == null) {
      return;
    }
    _calNeedShowTime([message], append: false);
    addMessage(message);
    scrollController.jumpTo(0);
    print("发送消息:${jsonEncode(message)}");
  }

  _handleSendResult(int? code, RCIMIWMessage? result) {
    if (code == 405) {
      MyToastUtil.showFormalToast("ta把你拉黑了，先让他把你\n从小黑屋放出来吧~");
      final time = result?.formatSendTime();
      if (time?.isNotEmpty == true) {
        state.messageGroupMap[time]?.messageList
            .removeWhere((msg) => (msg.message.messageId == result?.messageId));
        App.engine?.deleteLocalMessages([result!]);
      }

      return;
    }

    ///发送成功
    if (code == 0 && result != null) {
      for (final item in state.messageGroups) {
        final index = item.messageList
            .indexWhere((item) => (item.message.messageId == result.messageId));
        if (index >= 0) {
          item.messageList.removeAt(index);
          item.messageList.insert(
              index,
              MessageWrapper(result,
                  referenceMessage: _referenceMessage(result)));
          state.messageGroups.refresh();
          break;
        }
      }
    }
  }

  void sendImgMessage(String path) async {
    RCIMIWImageMessage? message = await App.engine?.createImageMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      path,
    );

    if (message == null) {
      return;
    }
    message.pushOptions = RCIMIWMessagePushOptions.create(
        pushTitle: "Ta给你发了一个图片", pushContent: "【图片】");
    _realSendMessage(message);
  }

//  加载emoj
  void _loadEmoj() async {
    Api.post((client) {
      return client.requestEmojResult();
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
}

extension RCIMIWMessageEx on RCIMIWMessage {
  //两条消息是否同一天
  bool sameDay(RCIMIWMessage? other) {
    if (other == null) {
      return false;
    }
    final date = sentTime != null
        ? DateTime.fromMillisecondsSinceEpoch(sentTime!)
        : DateTime.now();

    final dateOther = other.sentTime != null
        ? DateTime.fromMillisecondsSinceEpoch(other.sentTime!)
        : DateTime.now();
    return date.year == dateOther.year &&
        date.month == dateOther.month &&
        date.day == dateOther.day;
  }

  // 与另一条的消息的发送时间间隔超过 timeSecond 对应的秒数
  bool outerByTimeSeconds(RCIMIWMessage? other, {int timeSecond = 120}) {
    if (sentTime == null || other?.sentTime == null) {
      return true;
    }
    final timeInterval = sentTime! - other!.sentTime!;
    return (timeInterval < 0)
        ? -timeInterval >= timeSecond
        : timeInterval >= timeSecond;
  }

  // 与另一条的消息的发送时间间隔超过 timeSecond 对应的秒数
  bool needShowTime() {
    if (expansion == null) {
      return false;
    }
    return expansion!.containsKey("needShowTime1") &&
        expansion!["needShowTime1"] == "true";
  }

  String getMessageSendTime() {
    final time = DateTime.fromMillisecondsSinceEpoch(sentTime!);
    final format = DateFormat("HH:mm");
    return format.format(time);
  }

  String formatSendTime({String newPattern = "yyyy-MM-dd", String? local}) {
    final time = DateTime.fromMillisecondsSinceEpoch(sentTime!);
    final format = DateFormat(newPattern, local);
    return format.format(time);
  }
}
