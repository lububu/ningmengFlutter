import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/witch_poison/otherView/rule_dialog.dart';
import 'package:mika/view/witch_poison/otherView/stop_confirm_dialog.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../core/audio/audio_player_util.dart';
import '../../core/permission/permission_util.dart';
import '../../dialog/public_dialog.dart';
import '../../utils/text_input_limit.dart';
import '../contact/data/chat_items/message_type.dart';
import '../widgets/audio_record.dart';
import 'otherView/game_end_dialog.dart';
import 'otherView/game_fail_dialog.dart';
import 'otherView/game_poison_day_dark_dialog.dart';
import 'otherView/game_poison_day_light_dialog.dart';
import 'otherView/game_poison_my_turn_dialog.dart';
import 'otherView/game_poison_state_dialog.dart';
import 'otherView/game_win_dialog.dart';
import 'otherView/share_poison_game_dialog.dart';
import 'state.dart';

class WitchPoisonLogic extends GetxController {
  final WitchPoisonState state = WitchPoisonState();
  final userManager = Get.find<UserManager>();
  final key_room_owener = "room_member";
  final key_room_food_list = "key_room_food_list";
  final key_room_current_user = "key_room_current_user";
  final key_room_state = "room_game_state";
  final key_poison_config = "room_poison_config";
  final key_food_config = "room_food_config";
  final key_food_config_index = "room_food_config_index";
  final words = [
    "桀桀桀~~选一个吧",
    "这次绝对不会让你跑掉的",
    "怕了就直接投降吧",
    "不要妄想自己能逃得掉",
    "你已经被瞄准了",
    "你马上就要被抓住了"
  ];
  var wordIndex = 0;

  ///答对的文案
  final wordRights = [
    "可恶，居然真被你猜对了",
    "这次算你好运！",
    "嗯？又被你逃过一劫",
    "不要得意得太早了",
    "呵别以为你还能选对",
    "运气而已，有什么好得意的"
  ];
  final ScrollController scrollController = ScrollController();

  final TextEditingController textController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  AudioRecordLogic audioRecordLogic = AudioRecordLogic();

// 添加以下成员变量
  late String _currentAudioPath;
  late FlutterSoundRecorder _audioRecorder;
  FlutterSoundPlayer? _mPlayer;

  StreamSubscription<RecordingDisposition>? _recordingSubscription;

  @override
  void onInit() async {
    super.onInit();
    state.roomId = Get.parameters['roomId'] ?? "";
    state.myCode.value = userManager.user?.code ?? "";
    state.otherCode.value = userManager.user?.other_user?.code ?? "";
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    ///定义房主
    state.roomAdminCode.value = Get.parameters['adminCode'] ?? "";
    try {
      await App.engine?.leaveChatRoom(state.roomId);
    } catch (e) {
      print(e);
    }
    await App.engine?.getChatRoomAllEntries(state.roomId,
        callback: IRCIMIWGetChatRoomAllEntriesCallback(
            onSuccess: (Map? entity) async {
              if (entity?.isNotEmpty == true) {
                await handleEntityChange(entity!);
                _setEyeStatus();
              } else {
                _fillFood();
                _updateRoomEntity(
                    key_room_food_list, jsonEncode(state.foodImages));
              }
              if (state.gameStep.value == 0) {
                ssReportSSEEvent("witch_im", parameters: {"name": "匹配页"});
              }
            },
            onError: (int? code) {}));

    focusNode.addListener(focusChange);
    textController.addListener(onTextChange);

    ///监听游戏状态
    App.engine?.onChatRoomStatusChanged = roomStatusChange;
    App.engine?.onChatRoomEntriesChanged = roomEntityChange;
    MessageManager.addMessageListener(
        RCIMIWConversationType.chatroom, state.roomId, receiveNewMessage);
    App.engine?.joinChatRoom(state.roomId, 50, false, callback:
        IRCIMIWJoinChatRoomCallback(onChatRoomJoined: (code, targetId) {
      if (code != 0) {
        MyToastUtil.showFormalToast("加入游戏失败，重新加入");
        Get.back();
      }
    }));
    App.engine?.onChatRoomMemberChanged = roomMemberChange;

    _initAudioRecorder();
    initPlayer();
    _loadEmoj();
  }

  _fillFood() {
    Random random = Random();
    state.foodImages.clear();
    for (int i = 0; i < 12; i++) {
      while (true) {
        final id = (random.nextInt(60) + 1).toString();
        if (state.foodImages.contains(id)) {
          continue;
        }
        state.foodImages.add(id);
        break;
      }
    }
    print("填充食物完成:${jsonEncode(state.foodImages)}");
  }

  closeInput() {
    if (focusNode.hasFocus) {
      focusNode.unfocus();
    }
  }

  initPlayer() async {
    _mPlayer ??= FlutterSoundPlayer();
    await _mPlayer!.openPlayer();
  }

  void handleSendMessage(String text) {
    if (text.isNotEmpty) {
      sendMessage(text);
      textController.clear();
    }
  }

  void focusChange() {
    if (focusNode.hasFocus && state.showEmojiPicker.value) {
      state.showEmojiPicker.value = !state.showEmojiPicker.value;
    }
  }

  onTextChange() {
    final text = textController.text;
    state.canSend.value = text?.isNotEmpty == true;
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

  hideKeyboard() {
    focusNode.unfocus();
    if (state.showEmojiPicker.value) {
      state.showEmojiPicker.value = false;
    }
  }

  receiveNewMessage(RCIMIWMessage? msg) async {
    print("获得消息:${jsonEncode(msg)}");
    if (msg == null) {
      return;
    }
    if (msg is RCIMIWCustomMessage &&
        msg.policy == RCIMIWCustomMessagePolicy.status) {
      ///控制消息
      final action = msg.fields?["action"];
      switch (action) {
        case "startSelectPoisonFood":
          _startOne();
          break;
        case "realStart":
          _realStart("message");
          break;
        case "otherSelect":
          final index = int.parse(msg.fields?["index"] ?? "-1");
          if (index < 0) {
            break;
          }
          doFoodSelectAnimation(index, other: true);

          break;
        case "end":
          state.gameStep.value = 3;
          closeInput();
          await Get.dialog(GameWinDialog(),
                  useSafeArea: false,
                  barrierDismissible: false,
                  barrierColor: Colors.transparent)
              .then((_) {
            Get.back();
          });
          break;
      }
    } else {
      _resivedNewMessage(msg!);
    }
  }

  startGame() async {
    print("startGame");

    closeInput();

    ///等待vs动画完成
    await Future.delayed(const Duration(seconds: 2));
    if (MySPUtil.get<bool>("is_show_witch_rule") != true) {
      print("startGame1");
      MySPUtil.set("is_show_witch_rule", true);
      await showRuleDialog();
    }
    print("startGame2");
    Get.dialog(GamePoisonDayDarkDialog(),
            useSafeArea: false,
            barrierDismissible: false,
            barrierColor: const Color(0xff3D2545))
        .then((_) async {
      await Future.delayed(const Duration(milliseconds: 600));
      AudioPlayerUtil.play("audio/poison/poison_open_eye.mp3");
      await Future.delayed(const Duration(milliseconds: 200));
      _setEyeStatus();
    });
  }

  _setEyeStatus() async {
    //1：选择毒药中，2：开始中 3:已结束
    if (state.gameStep.value == 1) {
      state.eyeRepeat.value = true;
      if (state.meSelectPoison.value < 0) {
        state.eyeAnimation.value = "assets/lottie/poison_eye_run/data.json";
        state.word1.value = "女巫请睁眼";
        state.word2.value = "请选择你的毒药";
      } else {
        state.eyeAnimation.value = "assets/lottie/poison_eye_run/data.json";
        state.word1.value = "女巫请睁眼";
        state.word2.value = "等待对方下毒";
        state.word1Bg.value = "poison_status_word_bg2.webp";
      }
    } else if (state.gameStep.value == 2) {
      final myTurn = (state.currentTurnCode.value == state.myCode.value);
      if (myTurn) {
        if (state.eyeAnimation.value ==
            "assets/lottie/poison_eye_close/data.json") {
          state.eyeRepeat.value = false;
          state.eyeAnimation.value = "assets/lottie/poison_eye_open/data.json";
          await Future.delayed(const Duration(milliseconds: 500));
          state.eyeRepeat.value = true;
          state.eyeAnimation.value = "assets/lottie/poison_eye_run/data.json";
        } else {
          state.eyeRepeat.value = true;
          state.eyeAnimation.value = "assets/lottie/poison_eye_run/data.json";
        }
        state.word1.value = "选择吃掉一种食物";
        state.word2.value = words[wordIndex];
        state.word1Bg.value = "poison_status_word_bg1.webp";
      } else {
        state.word1.value = "等待ta选择";
        state.word2.value = "谁是那个幸运儿呢";
        state.word1Bg.value = "poison_status_word_bg2.webp";
        state.eyeRepeat.value = false;
        state.eyeAnimation.value = "assets/lottie/poison_eye_close/data.json";
      }
    }
  }

  showRuleDialog() async {
    await Get.dialog(RuleWidget(),
        useSafeArea: false,
        barrierColor: Colors.transparent,
        barrierDismissible: true);
  }

  doFoodSelectAnimation(int index, {bool other = false}) async {
    state.animationIndex.value = index;
    await Future.delayed(const Duration(milliseconds: 1000));
    state.animationIndex.value = -1;
    await Future.delayed(const Duration(milliseconds: 500));
    if (state.meSelectPoison.value == index ||
        state.otherSelectPoison.value == index) {
      return;
    }
    showTurnAnimation();
  }

  selectFood(int index) async {
    if (state.gameStep.value == 1) {
      ///选择毒药
      if (state.meSelectPoison.value >= 0) {
        return;
      }
      await Future.delayed(const Duration(milliseconds: 1000));

      ///执行动画
      _updateRoomEntity(_poisonSelectKey(), index.toString(),
          success: (success) {
        if (success) {
          MyToastUtil.showFormalToast("下毒成功!");
          state.meSelectPoison.value = index;
          state.foodSelectOrder.refresh();
          _doStartStepTwo(aaa: "selectFood");
        }
      });
      return;
    } else if (state.gameStep.value == 2) {
      if ((state.currentTurnCode.value != state.myCode.value)) {
        return;
      }
      _toggleTurn();

      ///发送消息让对边执行选择的动画
      _sendAction("otherSelect", {"index": index.toString()});
      await Future.delayed(const Duration(milliseconds: 1000));
      state.foodSelectOrder.add(state.myCode.value);
      state.foodSelectIndex.add(index);
      showTurnAnimation();
      final entity = {
        key_room_current_user: state.currentTurnCode.value,
        key_food_config: jsonEncode(state.foodSelectOrder),
        key_food_config_index: jsonEncode(state.foodSelectIndex),
      };

      _updateRoomEntitys(entity);
      AudioPlayerUtil.stopType();
      if (_isPoison(index)) {
        state.gameStep.value = 3;
        await Get.dialog(GamePoisonStateDialog(),
            barrierDismissible: false,
            useSafeArea: false,
            barrierColor: Colors.transparent);
        await Future.delayed(const Duration(milliseconds: 200));
        _sendAction("end");
        await Get.dialog(GameFailDialog(),
                barrierDismissible: false,
                useSafeArea: false,
                barrierColor: Colors.transparent)
            .then((_) {
          Get.back();
        });
      } else {
        state.wordIndex++;
        state.word.value = words[state.wordIndex.value % words.length];
        MyToastUtil.showFormalToast(
            wordRights[state.wordIndex.value % words.length]);
      }
    }
  }

  bool _isPoison(int index) {
    return state.meSelectPoison.value == index ||
        state.otherSelectPoison.value == index;
  }

  ///交换食物选择顺序
  _toggleTurn() {
    print("交换选择顺序");
    state.currentTurnCode.value = state.otherCode.value;
  }

  ///正式开始游戏
  _realStart(String from) async {
    print("_realStart:${from}");
    closeInput();
    await Get.dialog(GamePoisonDayLightDialog(),
            useSafeArea: false,
            barrierDismissible: false,
            barrierColor: Color(0xe6000000))
        .then((_) {
      showTurnAnimation();
    });
  }

  showTurnAnimation() async {
    if (state.currentTurnCode.value != state.myCode.value) {
      _setEyeStatus();
      return;
    }
    closeInput();
    await Get.dialog(GamePoisonMyTurnDialog(),
        barrierDismissible: false, barrierColor: const Color(0xFF2f2732));
    AudioPlayerUtil.play("audio/poison/poison_day_light_bgm.mp3",
        releaseMode: ReleaseMode.loop);
    _setEyeStatus();
    wordIndex++;
  }

  _sendAction(String action, [Map? other]) async {
    print("_sendAction:${action}");
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
        RCIMIWConversationType.chatroom,
        state.roomId,
        null,
        RCIMIWCustomMessagePolicy.status,
        "witch_poison_command",
        {"action": action, ...?other});
    if (message == null) {
      return;
    }
    final code = await App.engine?.sendMessage(message,
        callback: RCIMIWSendMessageCallback(
            onMessageSaved: (msg) {},
            onMessageSent: (int? code, RCIMIWMessage? result) {
              if (code == 0) {
                print("发送成功");
              } else {
                print("发送失败:${code}");
              }
            }));
  }

  roomStatusChange(String? targetId, RCIMIWChatRoomStatus? status) {
    print("聊天室变化:${status}");
    if (status != null) {
      if (state.gameStep.value == 1 || state.gameStep.value == 2) {
        Get.until((routes) {
          return (routes.settings.name?.startsWith(Routes.witchPoison) ??
              false);
        });
        //在游戏中有任何人离开游戏那么游戏结束
        Get.dialog(GameEndWidget(),
                barrierDismissible: false,
                useSafeArea: false,
                barrierColor: Colors.transparent,
                transitionDuration: const Duration(milliseconds: 300))
            .then((_) {
          Get.back();
        });
      }
    }
  }

  ///聊天室成员变化回调
  roomMemberChange(
      String? targetId, List<RCIMIWChatRoomMemberAction>? actions) {
    if (targetId != state.roomId) {
      return;
    }
    actions?.forEach((element) {
      if (element.actionType == RCIMIWChatRoomMemberActionType.join &&
          element.userId?.isNotEmpty == true) {
        final uid = element.userId!;
        print("加入房间:${uid}  ${state.gameStep.value}");
        if (state.gameStep.value != 0) {
          return;
        }

        ///游戏未开始
        if (uid == state.myCode.value) {
          state.meIsJoin.value = true;
          _updateRoomEntity(_joinKey(), "true");
          _doStartStepOne(aaa: "join");
        }
      }
    });
  }

  String _joinKey({bool me = true}) {
    return me
        ? "join_user_${state.myCode.value}"
        : "join_user_${state.otherCode.value}";
  }

  String _poisonSelectKey({bool me = true}) {
    return me
        ? "poison_select_${state.myCode.value}"
        : "poison_select_${state.otherCode.value}";
  }

  ///分享
  shareGame() {
    Get.dialog(SharePoisonWidget(),
        barrierDismissible: false,
        useSafeArea: false,
        barrierColor: Colors.transparent,
        transitionDuration: const Duration(milliseconds: 300),
        routeSettings: const RouteSettings(name: "share_game"));
  }

  stopGame() async {
    if (state.showEmojiPicker.value) {
      state.showEmojiPicker.value = false;
      return;
    }
    if (state.gameStep.value > 0) {
      final result = await Get.dialog(StopConfirmWidget(),
          useSafeArea: false,
          barrierDismissible: false,
          barrierColor: Colors.transparent);
      if (result) {
        Get.back();
        return;
      }
    } else {
      Get.back();
    }
  }

  _updateRoomEntity(String key, String value,
      {Function(bool success)? success}) {
    print("添加了属性:${key}  ${value}");
    final code = App.engine?.addChatRoomEntry(
        state.roomId, key, value, false, true,
        callback: IRCIMIWAddChatRoomEntryCallback(onChatRoomEntryAdded: (code) {
      if (code != 0) {
        MyToastUtil.showFormalToast("网络似乎不太好");
      }
      success?.call(code == 0);
    }));
  }

  _updateRoomEntitys(Map<String, dynamic> entity,
      {Function(bool success)? success}) {
    App.engine?.addChatRoomEntries(state.roomId, entity, false, true, callback:
        IRCIMIWAddChatRoomEntriesCallback(
            onChatRoomEntriesAdded: (int? code, Map? errors) {
      if (code != 0) {
        MyToastUtil.showFormalToast("网络似乎不太好");
      }
      success?.call(code == 0);
    }));
  }

  var startTime = 0;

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

      await _audioRecorder.startRecorder(
        toFile: _currentAudioPath,
        codec: codec,
      );

      startTime = DateTime.now().millisecondsSinceEpoch;
    } catch (e) {
      //Codec not supported.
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

  void toggleEmojiPicker() {
    state.showEmojiPicker.value = !state.showEmojiPicker.value;
    if (state.showEmojiPicker.value) {
      focusNode.unfocus();
      state.inputTypeKeyboard.value = true;
    } else {
      focusNode.requestFocus();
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
      state.messages.refresh();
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
        });
      } else {
        closePublicPermissionDialog();
        MyToastUtil.showFormalToast('获取权限失败辣~');
      }
    }
  }

  void _resivedNewMessage(RCIMIWMessage message) async {
    print("插入消息：${jsonEncode(message)}");
    state.messages.insert(0, message);
    state.messages.refresh();
  }

  roomEntityChange(
    RCIMIWChatRoomEntriesOperationType? operationType,
    String? roomId,
    Map? entries,
  ) {
    print("聊天室属性变化:${jsonEncode(entries)}");
    if (roomId != state.roomId) {
      return;
    }
    if (entries == null) {
      return;
    }
    handleEntityChange(entries);
  }

  _closeShare() {
    ///关闭分享
    if (Get.rawRoute?.settings.name == "share_game") {
      Get.back();
    }
  }

  ///聊天室属性变化
  handleEntityChange(Map<dynamic, dynamic> entries) async {
    print("handleEntityChange: ${jsonEncode(entries)}");
    final gameState = entries[key_room_state];
    if (gameState != null) {
      state.gameStep.value = int.parse(gameState);
      if (gameState != 0) {
        _closeShare();
      }
    }
    final poisonConfig = entries[_poisonSelectKey()];
    if (poisonConfig != null) {
      state.meSelectPoison.value = int.parse(poisonConfig);
    }
    final otherPoisonConfig = entries[_poisonSelectKey(me: false)];
    if (otherPoisonConfig != null) {
      state.otherSelectPoison.value = int.parse(otherPoisonConfig);
    }

    final foodConfigIndex = entries[key_food_config_index];
    if (foodConfigIndex != null) {
      state.foodSelectIndex.value =
          (jsonDecode(foodConfigIndex) as List<dynamic>)
              .map((v) => v as int)
              .toList();
    }

    final roomCurrentUser = entries[key_room_current_user];
    if (roomCurrentUser != null) {
      final currentCode = roomCurrentUser as String;
      if (currentCode != state.currentTurnCode.value) {
        state.currentTurnCode.value = currentCode;
      }
    }

    final foodConfig = entries[key_food_config];
    if (foodConfig != null) {
      state.foodSelectOrder.value = (jsonDecode(foodConfig) as List<dynamic>)
          .map((v) => v.toString())
          .toList();
    }
    final roomFood = entries[key_room_food_list];
    if (roomFood != null) {
      state.foodImages.value = (jsonDecode(roomFood) as List<dynamic>)
          .map((v) => v.toString())
          .toList();
    }

    final meJoinEntity = entries[_joinKey()];
    if (meJoinEntity != null) {
      state.meIsJoin.value = true;
    }
    final otherJoinEntity = entries[_joinKey(me: false)];
    if (otherJoinEntity != null) {
      state.otherIsJoin.value = true;
    }
    _doStartStepOne(aaa: "entries");
    _doStartStepTwo(aaa: "entries");
  }

  ///开始毒药选择
  _doStartStepOne({String aaa = ""}) async {
    print(
        "_doStart:${aaa} ${state.meIsJoin.value}  ${state.otherIsJoin.value}  ${state.gameStep.value} ${state.myCode.value} ${state.roomAdminCode.value}");
    if (state.gameStep.value != 0) {
      return;
    }
    if (state.roomAdminCode.value != state.myCode.value) {
      return;
    }
    if (!state.meIsJoin.value || !state.otherIsJoin.value) {
      return;
    }

    _startOne();
    ///如果还未开始
    _sendAction("startSelectPoisonFood");
  }

  ///执行毒药前的动画
  _startOne() async {
    await _closeShare();
    await startGame();
    state.gameStep.value = 1;
    _updateRoomEntity(key_room_state, "1");
    ssReportSSEEvent("witch_im", parameters: {"name": "游戏页"});
  }

  _doStartStepTwo({String aaa = ""}) async {
    _setEyeStatus();
    print(
        "_doStart:${aaa} ${state.meIsJoin.value}  ${state.otherIsJoin.value}  ${state.gameStep.value} ${state.myCode.value} ${state.roomAdminCode.value}");
    if (state.gameStep.value != 1) {
      return;
    }
    if (state.roomAdminCode.value != state.myCode.value) {
      return;
    }
    if (state.meSelectPoison.value < 0 || state.otherSelectPoison.value < 0) {
      return;
    }
    state.gameStep.value = 2;
    state.currentTurnCode.value = state.roomAdminCode.value;
    _updateRoomEntitys({
      key_room_state: state.gameStep.value.toString(),
      key_room_current_user: state.currentTurnCode.value
    }, success: (success) {
      if (success) {
        _realStart("startTurnGame");
        _sendAction("realStart");
      }
    });
  }

  @override
  void onClose() {
    MessageManager.removeMessageListener(
        RCIMIWConversationType.chatroom, state.roomId);
    App.engine?.onChatRoomStatusChanged = null;
    App.engine?.onChatRoomMemberChanged = null;
    App.engine?.onChatRoomEntriesChanged = null;
    App.engine?.leaveChatRoom(state.roomId, callback:
        IRCIMIWLeaveChatRoomCallback(onChatRoomLeft: (code, targetId) {
      if (code != 0) {}
    }));
    Api.post((client) => client.poisonStop(state.roomId))
        .then((_) {})
        .catchError((e) {});
    AudioPlayerUtil.stopType();
    super.onClose();
  }

  void sendMessage(String word) async {
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.chatroom,
      state.roomId,
      null,
      word,
    );
    if (message == null) {
      return;
    }

    _realSendMessage(message);
  }

  ///创建语音消息
  void addAudioMessage(String path, int duration) async {
    RCIMIWVoiceMessage? message = await App.engine?.createVoiceMessage(
      RCIMIWConversationType.chatroom,
      state.roomId,
      null,
      path,
      duration,
    );
    if (message == null) {
      return;
    }
    _realSendMessage(message);
  }

  void addEmoji(Map emoji) async {
    final emj = {};
    emj["emoji"] = emoji["image"];
    emj["name"] = emoji["name"];
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
      RCIMIWConversationType.chatroom,
      state.roomId,
      null,
      RCIMIWCustomMessagePolicy.normal,
      EMOJI_MESSAGE,
      emj,
    );
    if (message == null) {
      return;
    }
    state.showEmojiPicker.value = false;

    _realSendMessage(message);
  }

  /// 真实发送消息的地方
  void _realSendMessage(RCIMIWMessage message) async {
    ///计时30秒后自动发送一条命令消息，以触发融云自动踢人功能
    if (userManager.blackOther.value) {
      MyToastUtil.showFormalToast("你已把ta拉黑，把ta从小黑屋\n放出来才能发送消息哦");
      return;
    }
    message.pushOptions =
        RCIMIWMessagePushOptions.create(disableNotification: true);
    int? code = -1;
    if (message.messageType == RCIMIWMessageType.text) {
      code = await App.engine?.sendMessage(message,
          callback: RCIMIWSendMessageCallback(onMessageSaved: (msg) {
            _onMessageSaved(msg);
          }, onMessageSent: (int? code, RCIMIWMessage? result) {
            _handleSendResult(code, result);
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

  _onMessageSaved(RCIMIWMessage? message) {
    if (message == null) {
      return;
    }
    state.messages.insert(0, message);
    scrollController.jumpTo(0);
    print("发送消息:${jsonEncode(message)}");
  }
}
