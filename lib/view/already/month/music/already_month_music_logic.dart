import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../core/audio/already_month_bg_audio_player_util.dart';
import '../../../../core/audio/bg_audio_player_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../route/Routes.dart';
import 'already_month_music_state.dart';

class AlreadyMonthMusicLogic extends GetxController with SingleGetTickerProviderMixin, WidgetsBindingObserver{
  final AlreadyMonthMusicState state = AlreadyMonthMusicState();

  /// 手机布局默认不可见
  double containerPosition = -700.0;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addObserver(this);

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    BgMusicHelper.stop();

    initClosePageLottieAnimation();
    initFingerLottieAnimation();
  }

  @override
  void onReady() {
    super.onReady();
    showMobile();
  }

  @override
  void onClose() {
    print('满月关闭页面---播放器');

    WidgetsBinding.instance.removeObserver(this);

    state.musicalNoteAnimationController.dispose();
    state.fingerAnimationController.dispose();

    BgMusicHelper.play();
    if(state.isStartPlay.value == true){
      AlreadyMonthBgAudioPlayerUtil.stop();
    }
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appLifecycleState) {
    if (appLifecycleState == AppLifecycleState.resumed) {
      print("页面可见性---resumed");
      AlreadyMonthBgAudioPlayerUtil.play();
    }

    if (appLifecycleState == AppLifecycleState.paused) {
      print("页面可见性---paused");
      AlreadyMonthBgAudioPlayerUtil.stop();
    }
  }

  /// --------------------------------------------------手指提示动画相关
  /// 初始化手指提示Lottie动画
  void initFingerLottieAnimation() {
    state.fingerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    state.fingerAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        state.fingerAnimationController.reset();
        state.isFingerShow.value = false;
        Future.delayed(const Duration(milliseconds: 2500), () {
          if(state.isStartPlay.value == false){
            state.isFingerShow.value = true;
            showFingerAnimation();
          }
        });
      }
    });

  }

  /// 启动手指提示动画
  void showFingerAnimation() {
    state.isFingerShow.value = true;
    state.fingerAnimationController.forward();
  }

  /// 停止手指提示动画
  void stopFingerAnimation() {
    state.isFingerShow.value = false;
    state.fingerAnimationController.stop();
  }


  /// --------------------------------------------------音符Lottie动画相关
  /// 初始化音符Lottie动画
  void initClosePageLottieAnimation() {
    state.musicalNoteAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
  }

  /// 启动音符动画
  void startMusicalNoteAnimation() {
    state.musicalNoteAnimationController.forward();
  }

  /// --------------------------------------------------手机布局动画相关
  /// 显示手机布局
  void showMobile() {
    Future.delayed(const Duration(milliseconds: 200), () {
      containerPosition = 0.0;
      update();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      containerPosition = 0.0;
      showFingerAnimation();
    });
  }

  /// 隐藏手机布局
  void hideMobile() {
    containerPosition = -700.0;
    update();
    Get.toNamed(Routes.alreadyMonthVideoPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
  }

  /// --------------------------------------------------其他
  /// 启动文字动画
  void startTextAnimation() {
    state.showText.value = true;
    state.textAnimation.value = true;
  }

  /// 启动音乐播放
  void startMusicPlay() {
    if(state.isStartPlay.value == false){
      state.isStartPlay.value = true;
      AlreadyMonthBgAudioPlayerUtil.play();
      stopFingerAnimation();
      startTextAnimation();
      startMusicalNoteAnimation();
      startCompleteTimer();
    }
  }

  /// 3秒播放完计时
  void startCompleteTimer() {
    Future.delayed(const Duration(seconds: 3), () {
      hideMobile();
    });
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullMonthCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }
}
