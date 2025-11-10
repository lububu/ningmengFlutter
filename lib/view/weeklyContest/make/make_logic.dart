import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../core/audio/audio_player_util.dart';
import 'make_state.dart';

class MakeLogic extends GetxController with SingleGetTickerProviderMixin{
  final MakeState state = MakeState();

  @override
  void onInit() {
    super.onInit();
    if(Get.arguments != null){
      state.designMakeBean.value = Get.arguments['designMakeBean'];
    }

    setGrade();
    initFirstAnimation();
    initTwoAnimation();
    initFurnitureScaleAnimation();
    AudioPlayerUtil.play('audio/lottery/lottery.mp3');
  }

  @override
  void onClose() {
    AudioPlayerUtil.stopType();
    state.firstAnimationController.dispose();
    state.twoAnimationController.dispose();
    state.furnitureScaleController.dispose();
    super.onClose();
  }

  /// 家具等级赋值
  void setGrade() {
    switch(state.designMakeBean.value?.grade){
      case 1:
        state.twoLottieUrl.value = 'assets/lottie/raffle/r/data.json';
        break;
      case 2:
        state.twoLottieUrl.value = 'assets/lottie/raffle/sr/data.json';
        break;
      case 3:
        state.twoLottieUrl.value = 'assets/lottie/raffle/ssr/data.json';
        break;
    }
  }

  /// 初始化第一段动画
  void initFirstAnimation() {
    state.firstAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..forward();

    state.firstAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        state.twoAnimationController.forward();
        state.isShowTwoLottie.value = true;
        state.isShowFurnitureInfo.value = true;
        state.furnitureScaleController.forward();
        playSound();
      }
    });
  }

  /// 初始化第二段动画
  void initTwoAnimation() {
    state.twoAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    state.twoAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 2000), () {
          Get.back(result: false);
        });
      }
    });
  }

  /// 初始化家具缩放动画
  void initFurnitureScaleAnimation() {
    // 初始化家具缩放动画控制器
    state.furnitureScaleController = AnimationController(
      duration: const Duration(milliseconds: 1000), // 动画总时长
      vsync: this,
    );

    // 创建缩放动画，并应用弹性曲线
    state.furnitureScaleAnimation = Tween<double>(
      begin: 0.0, // 动画起始值，可根据需要调整，如0.5表示从一半大小开始
      end: 1.0,   // 动画结束值，正常大小
    ).animate(
      CurvedAnimation(
        parent: state.furnitureScaleController,
        curve: Curves.elasticOut, // 将弹性曲线应用在这里！
      ),
    );
  }

  /// 播放对应音效
  void playSound() {
    String sound = '';
    switch(state.designMakeBean.value?.grade){
      case 1:
        sound = 'audio/workshop/r/r.mp3';
        break;
      case 2:
        sound = 'audio/workshop/sr/sr.mp3';
        break;
      case 3:
        sound = 'audio/workshop/ssr/ssr.mp3';
    }
    if(sound != ''){
      AudioPlayerUtil.play(sound);
    }
  }

}
