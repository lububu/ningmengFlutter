import 'dart:async';
import 'dart:math';

import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../app.dart';
import '../../../../core/audio/already_week_bg_audio_player_util.dart';
import '../../../../core/audio/bg_audio_player_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../route/Routes.dart';
import 'already_week_music_state.dart';


class AlreadyWeekMusicLogic extends GetxController
    with SingleGetTickerProviderMixin, WidgetsBindingObserver {

  final AlreadyWeekMusicState state = AlreadyWeekMusicState();

  /// 手机布局默认不可见
  double containerPosition = -700.0;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addObserver(this);

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    BgMusicHelper.stop();

    initNeedleAnimation();
    initRecordAnimation();
    initProgressAnimation();
    initFingerLottieAnimation();
  }

  @override
  void onReady() {
    super.onReady();
    showMobile();
  }

  @override
  void onClose() {
    print('满周关闭页面---播放器');

    WidgetsBinding.instance.removeObserver(this);

    state.needleController.dispose();
    state.recordController.dispose();
    state.progressController.dispose();
    state.fingerAnimationController.dispose();
    stopTimer();

    BgMusicHelper.play();
    if(state.isStartAnimation.value == true){
      AlreadyWeekBgAudioPlayerUtil.stop();
    }
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appLifecycleState) {
    if (appLifecycleState == AppLifecycleState.resumed) {
      print("页面可见性---resumed");
      AlreadyWeekBgAudioPlayerUtil.play();
    }

    if (appLifecycleState == AppLifecycleState.paused) {
      print("页面可见性---paused");
      AlreadyWeekBgAudioPlayerUtil.stop();
    }
  }

  /// --------------------------------------------------唱针动画相关
  /// 初始化唱针动画
  void initNeedleAnimation(){
    state.needleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // 旋转动画：从0度到-70度(逆时针)
    state.needleAnimation = Tween<double>(
      begin: 0,
      end: -70 * (pi / 180),
    ).chain(CurveTween(curve: Curves.easeOut))
        .animate(state.needleController);

    // 监听动画状态
    state.needleAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startAnimationAndRecordAnimation();
        startProgressAnimation();
      }
    });

    state.needleAnimation.addListener(() => update());
  }

  /// 启动唱针动画
  void startNeedleAnimation() {
    state.needleController.forward();
  }

  /// --------------------------------------------------唱片旋转动画相关
  /// 初始化唱片旋转动画
  void initRecordAnimation() {
    state.recordController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),  // 1秒旋转一圈
    );

    // 设置循环旋转（0到360度）
    state.recordAnimation = Tween<double>(begin: 0, end: 2 * pi)
        .animate(state.recordController)
      ..addListener(() {
        state.recordRotation.value = state.recordAnimation.value;
      });
  }

  /// 启动唱片动画
  void startRecordAnimation() {
    state.recordController.repeat();
  }

  /// 停止唱片动画
  void stopRecordAnimation() {
    state.recordController.stop();
  }

  /// --------------------------------------------------进度条动画相关
  /// 初始化进度条动画
  void initProgressAnimation() {
    // 每次调用前取消之前的定时器和重置进度条
    state.progress.value = 0.0;

    state.progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // 3秒完成进度条动画
    );
    state.progressTween = Tween<double>(begin: 0, end: 0.6);

    state.progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        stopRecordAnimation();
        Future.delayed(const Duration(milliseconds: 300), () {
          hideMobile();
        });
      }
    });

    state.progressController.addListener(() {
      state.progress.value = state.progressTween.evaluate(state.progressController);
    });
  }

  /// 启动进度条动画
  void startProgressAnimation() {
    state.progressController.forward();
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
          if(state.isStartAnimation.value == false){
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

    Get.toNamed(Routes.alreadyWeekBookPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
  }

  /// --------------------------------------------------进度条动画相关
  /// 启动计时器
  void startTimer() {
    state.currentTime.value = 0;
    Future.delayed(const Duration(milliseconds: 1000), () {
      state.timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (state.currentTime.value < 3) {
          state.currentTime.value++;
        } else {
          timer.cancel();
        }
      });
    });
  }

  /// 停止计时器
  void stopTimer() {
    if(state.isStartAnimation.value){
      state.timer.cancel();
    }
  }

  /// --------------------------------------------------其他
  /// 获取唱针旋转角度
  double getNeedleRotation(){
    return state.needleRotation.value = state.needleAnimation.value;
  }

  /// 启动文字动画和唱片动画
  void startAnimationAndRecordAnimation() {
    state.showText.value = true;
    state.textAnimation.value = true;
    startRecordAnimation();
  }

  /// 启动播放动画
  void startPlayAnimation() {
    if(state.isStartAnimation.value == false){
      AlreadyWeekBgAudioPlayerUtil.play();
      state.isStartAnimation.value = true;
      stopFingerAnimation();
      startTimer();
      startNeedleAnimation();
    }
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullWeekCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }
}