import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:video_player/video_player.dart';

import '../../../bean/game_bean.dart';
import '../../../bean/meme_question_bean.dart';
import '../../../core/audio/audio_player_util.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/meme_theater_watch_dialog.dart';
import '../../../net/api.dart';
import '../../../utils/Analytics.dart';
import 'meme_theater_state.dart';

class MemeTheaterLogic extends GetxController with SingleGetTickerProviderMixin{
  final MemeTheaterState state = MemeTheaterState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    doHttpGetGameDetail();
  }

  @override
  onClose() {
    state.audioPlayControllers.forEach((controller){
      controller.dispose();
    });
  }

  /// 获取游戏信息（猫meme小剧场）
  doHttpGetGameDetail() {
    final memeGameBean = MySPUtil.get("memeGameBean");

    if(null == memeGameBean){
      Api.post((client) {
        return client.getMemeQuestion();
      }, isShowDialog: true).then((result) async {
        state.gameBean.value = result;
        initLottieController(result?.answers);
        ssReportSSEEvent("guess_reply_im",parameters: {"type":"猫meme小剧场"});
        String memeGameBeanJson = json.encode(state.gameBean.value);
        MySPUtil.set("memeGameBean", memeGameBeanJson);
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }else{
      final memeGameBeanMap = json.decode(memeGameBean);
      state.gameBean.value = MemeQuestionBean.fromJson(memeGameBeanMap);
      initLottieController(state.gameBean.value?.answers);
    }
  }

  /// 初始化声音播放Lottie控制器
  void initLottieController(List<String>? audioUrls) {
    audioUrls?.forEach((item){
      state.audioPlayControllers.add(AnimationController(vsync: this, duration: const Duration(milliseconds: 600), value: 1.0));
    });

    state.audioPlayControllers.refresh();
  }

  /// 提交
  Future<void> onClickSubmit() async {
    if(state.selectIndex.value == 99){
      MyToastUtil.showFormalToast('请选择答案呦~');
      return;
    }

    // 答案
    final answer = state.gameBean.value!.audio;
    // 选择的音频
    final selectAudio = state.gameBean.value!.answers![state.selectIndex.value];

    Api.post((client) {
      return client.answerMemeQuestion(state.gameBean.value!.id!, answer == selectAudio ? true : false);
    }).then((result) async {
      if(answer == selectAudio){
        answerCorrect(selectAudio, answer!);
      }else{
        answerError(selectAudio, answer!);
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 答案正确
  void answerCorrect(String selectAudio, String answer){
    AudioPlayerUtil.play("audio/interaction_game_correct/correct.mp3");
    MySPUtil.remove("memeGameBean");

    showAnswerFeedbackDialog('猜对咯');

    Future.delayed(const Duration(milliseconds: 2000), () {
      closeAnswerFeedbackDialog();
      ssReportSSEEvent("guess_suc",parameters: {"type":"猫meme小剧场","over":true});
      showMemeTheaterWatchDialog(state.gameBean.value!.video!)
          .then((_) {
        Get.back(result: {"isCorrect":"correct","id":state.gameBean.value?.id, "answer":answer});
      });
    });
  }

  /// 答案错误
  Future<void> answerError(String selectAudio, String answer) async {
    AudioPlayerUtil.play("audio/interaction_game_error/error.mp3");
    MySPUtil.remove("memeGameBean");
    ssReportSSEEvent("guess_suc",parameters: {"type":"猫meme小剧场","over":false});

    showAnswerFeedbackDialog('猜错咯');
    await Future.delayed(const Duration(milliseconds: 2000));
    closeAnswerFeedbackDialog();

    Get.back(result: {"isCorrect":"error", "id":state.gameBean.value?.id, "answer":answer});
  }

  /// 选择答案
  void onClickOption(int index) {
    state.selectIndex.value = index;
    AudioPlayerUtil.playUrl(state.gameBean.value!.answers![index]);
    state.audioPlayControllers[index].reset();
    state.audioPlayControllers[index].forward();
  }

  /// 选项名转换
  String getOptionName(int index) {
    var optionName = '';
    switch (index) {
      case 0:
        optionName = 'A';
        break;
      case 1:
        optionName = 'B';
        break;
      case 2:
        optionName = 'C';
        break;
    }
    return optionName;
  }
}
