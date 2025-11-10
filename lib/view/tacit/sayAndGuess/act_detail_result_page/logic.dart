import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:mika/bean/say_and_guess_chat_list.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../app.dart';
import '../../../../net/api.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import 'state.dart';

class SayAndGuessDetailResultPageLogic extends GetxController
    with GetSingleTickerProviderStateMixin ,WidgetsBindingObserver{
  final SayAndGuessDetailResultPageState state =
      SayAndGuessDetailResultPageState();
  final userManager = Get.find<UserManager>();

  UserManager userCenter = Get.find<UserManager>();

  int time = DateTime.now().millisecondsSinceEpoch;
  bool _isLoading = false;
  final ScrollController scrollController = ScrollController();

  late FlutterSoundPlayer _mPlayer;

  late AnimationController controller;

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("tacit_speak_im", parameters: {"page_name": "阅卷完成页"});
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.questionId.value = Get.arguments as int;
    WidgetsBinding.instance.addObserver(this); // 注册监听
    requestDetail();

    _initVoicePlayControl();
    initPlayer();
  }

  _initVoicePlayControl() {
    controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.value = 1;
    });
  }

  stopAllPlay() {
    state.videoPlayerController.value?.pause();
    stopAudio();
  }

  void stopAudio() {
    if (!controller.isCompleted) {
      controller.stop();
      controller.value = 1;
      _mPlayer!.stopPlayer();
    }
  }

  initPlayer() async {
    _mPlayer = FlutterSoundPlayer();
    await _mPlayer.openPlayer();
  }

  ///播放我的出题
  playMyVoice() async {
    if (!controller.isCompleted) {
      stopAllPlay();
      return;
    }
    final audioData = state.question.value;
    if (audioData?.isNotEmpty != true) {
      return;
    }
    stopAllPlay();
    controller.repeat();
    if (_mPlayer!.isPlaying) {
      _mPlayer!.stopPlayer();
    }
    final data = base64Decode(audioData!);
    await _mPlayer!.startPlayer(
        fromDataBuffer: data,
        codec: Codec.aacADTS,
        whenFinished: () {
          controller.stop();
          controller.value = 1;
        });
  }

  @override
  void dispose() {

    super.dispose();
  }
  @override
  onClose() {
    controller?.dispose();
    _mPlayer.stopPlayer();
    scrollController.dispose();
    state.videoPlayerController.value?.dispose();
    WidgetsBinding.instance.removeObserver(this); // 注册监听
    super.onClose();
  }
  void _loadMessage(int sendTime) {
    if (state.groupId.value.isEmpty) {
      return;
    }
    IRCIMIWGetMessagesCallback callback =
        IRCIMIWGetMessagesCallback(onSuccess: (List<RCIMIWMessage>? t) async {
      print("融云消息:${t?.length}");
      if (t?.isNotEmpty != true) {
        return;
      }
      final haveItems = state.messages.value;
      if (haveItems.isEmpty) {
        state.messages.addAll(t!);
      }
      print("融云消息:${t?.length}");
      for (RCIMIWMessage item in t!) {
        final isAdd = (haveItems
                .firstWhereOrNull((it) => it.messageUId == item.messageUId)) !=
            null;

        print("融云消息:${isAdd}  ${jsonEncode(item)}");
        if (isAdd) {
          continue;
        }
        state.messages.insert(0, item);
      }
      state.messages.refresh();
    }, onError: (int? code) {
      print("融云消息获取失败:${code}");
    });
    App.engine
        ?.getMessages(
            RCIMIWConversationType.group,
            state.groupId.value,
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



  var first = true;

  requestDetail() async {
    var data = await Api.post(
        (client) => client.tacitAudioDetail(state.questionId.value));
    if (data == null) {
      MyToastUtil.showFormalToast("获取详情数据失败啦，请稍后再试");
      Get.back();
      return;
    }
    state.score.value = data!.score ?? 0;
    final actorCode = data!.userCode;
    state.resultSImg.value = data!.question?.img ?? "";
    state.questionVideo.value = data!.question?.video ?? "";

    ///出题方是自己
    if (actorCode == userManager.user?.code) {
      state.isActor.value = true;
      state.actorHead.value = userManager.user?.head ?? "";
      state.actorName.value = userManager.user?.name ?? "";
      state.guesserName.value = userManager.user?.other_user?.name ?? "";
    } else {
      state.isActor.value = false;
      state.actorHead.value = userManager.user?.other_user?.head ?? "";
      state.actorName.value = userManager.user?.other_user?.name ?? "";
      state.guesserName.value = userManager.user?.name ?? "";
    }
    state.answer.value = data!.answers ?? [];
    state.question.value = data!.audio ?? "";
    if (data!.createTime != null) {
      final date = DateTime.parse(data!.createTime!);
      state.dataString.value = date.formatDateTime(partten: "yyyy.M.d");
    } else {
      state.dataString.value = "--";
    }
    state.groupId.value = data!.groupId ?? "";
    _loadSelfServiceMessage(time, showLoading: true).then((_) {
      _loadMessage(DateTime.now().millisecondsSinceEpoch);
    });
    initVideoPlayer();
  }


  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // 应用进入后台（锁屏/Home键）
      stopAudio();
    } else if (state == AppLifecycleState.resumed) {
      // 应用进入前台
      resetVideo();
    }
  }

  restart() async {
    print("restartVideo:${state.videoPlayerController.value?.value}");
    final playValue = state.videoPlayerController.value?.value;
    if (playValue?.isPlaying == true && playValue?.isInitialized == true ) {
      state.videoPlayerController.value?.removeListener(restart);
      print("restartVideo:111");
      // await Future.delayed(Duration(milliseconds: 100));
      await state.videoPlayerController.value?.pause();
      await state.videoPlayerController.value?.seekTo(Duration.zero);
    }
  }

  resetVideo() async {
    print("视频：resetVideo");
    if (state.videoPlayerController.value?.value.isEnded == true) {
      print("视频：resetVideo111");
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await state.videoPlayerController.value?.stop();
        await state.videoPlayerController.value?.play();
        state.videoPlayerController.value?.addListener(restart);
      });
    }
  }

  playVideo() async {
    stopAudio();
    if (state.videoPlayerController.value == null) {
      initVideoPlayer();
      return;
    }
    if (state.videoPlayerController.value?.value?.isEnded == true) {
      state.videoPlayerController.value!.stop();
    }
    state.videoPlayerController.value?.play();
  }
  initVideoPlayer() async {
    try {
      await state.videoPlayerController.value?.stop();
      await state.videoPlayerController.value?.dispose();
    } catch (e) {
      print(e);
    }
    state.videoPlayerController.value = VlcPlayerController.network(
        state.questionVideo.value,
        autoInitialize: true,
        hwAcc: HwAcc.full,
        autoPlay: false,
        options: VlcPlayerOptions());
    state.videoPlayerController.value!.addListener(() async {
      final isPlaying = await state.videoPlayerController.value!.isPlaying();
      state.videoIsPlay.value = isPlaying ?? false;
      if (isPlaying == true) {
        stopAudio();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      state.videoPlayerController.value?.addListener(restart);
      state.videoPlayerController.value?.addOnInitListener(() {
        state.videoPlayerController.value?.play();
      });
    });
  }
  ///加载自己服务器的聊天数据
  Future<void> _loadSelfServiceMessage(int sendTime,
      {int count = 30, bool showLoading = false}) async {
    if (state.groupId.value.isEmpty) {
      return;
    }
    print("加载消息：${sendTime}  ${state.noHistoryForSelf.value} ");
    if (state.noHistoryForSelf.value) {
      _isLoading = false;
      return;
    }
    _isLoading = true;
    try {
      final list = await Api.post(
          (client) => client.tacitAudioChatDetail(
              state.questionId.value, sendTime, count),
          isShowDialog: showLoading);
      final items = await _transSelfItems(list?.items);
      final size = list?.items?.length ?? 0;
      print("加载消息：大小 ${size}");
      if (size < count) {
        state.noHistoryForSelf.value = true;
      }
      _isLoading = false;
      if (items?.isNotEmpty == true) {
        _calNeedShowTime(items!);
        state.messages.addAll(items!);
        time = items!.last.sentTime!;
      }
      _isLoading = false;
    } catch (e) {
      print(e);
      _isLoading = false;
    }
    return;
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

  _transSelfItems(List<Items>? items) async {
    if (items?.isNotEmpty != true) {
      return null;
    }
    print("转换消息");
    var list = <RCIMIWMessage>[];
    final myCode = userCenter.user?.code ?? "";
    final allIds = state.messages.map((e) => e.messageUId);
    final okType = ["RC:HQVCMsg", "RC:TxtMsg", "RC:ImgMsg", "RC:IWNormalMsg"];
    for (var element in items!) {
      if (element.messageId != null && allIds.contains(element.messageId)) {
        continue;
      }
      if (!okType.contains(element.type)) {
        continue;
      }
      final message = await element.toRongMessage(state.groupId.value, myCode);
      if (message != null) {
        list.add(message);
      }
    }
    print("消息转换完成：${list.length}");
    return list;
  }
}
