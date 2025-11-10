import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../app.dart';
import '../../../../core/audio/audio_player_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../route/Routes.dart';
import '../../../../utils/utils.dart';
import 'already_month_jigsaw_state.dart';

class AlreadyMonthJigsawLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyMonthJigsawState state = AlreadyMonthJigsawState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    initJigsawAnimation();
    initAutoFingerAnimation();
    initJigsawOpacityAnimation();
    initRotateAnimation();
    initMaskOpacityAnimation();
  }

  @override
  void onClose() {
    print('满月关闭页面---拼图');
    state.jigsawAnimationController.dispose();
    state.isFingerControllerDisposed.value = false;
    state.autoFingerController.dispose();
    state.jigsawOpacityAnimationController.dispose();
    state.rotateAnimationController.dispose();
    state.maskOpacityAnimationController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------手指提示动画相关
  /// 初始化手指提示动画
  void initAutoFingerAnimation(){
    state.autoFingerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 动画总时长
    );

    state.autoFingerAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -20), // 向上滑动30像素
    ).animate(
      CurvedAnimation(
        parent: state.autoFingerController,
        curve: Curves.easeInOutQuad,
      ),
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        state.autoFingerController.reverse();
      }
    });
  }

  /// 启动提示手指周期性任务
  void startPeriodicTask() {
    state.promptTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (state.isFingerControllerDisposed.value) {
        timer.cancel(); // 如果已释放，取消定时器
        return;
      }

      state.promptCounter.value++;
      if (!state.autoFingerController.isAnimating) {
        state.autoFingerController.forward();
      }
    });
  }

  /// 停止手指提示动画
  void stopAutoFingerAnimation() {
    state.autoFingerController.stop();
    state.isFingerControllerDisposed.value = true;
  }

  /// --------------------------------------------------拼图布局上移动画相关
  /// 初始化拼图布局上移动画
  void initJigsawAnimation() {
    state.jigsawAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.jigsawAnimation = Tween<double>(
        begin: state.jigsawTopValue.value,
        end: 0,
    ).animate(
      CurvedAnimation(
        parent: state.jigsawAnimationController,
        curve: Curves.easeInOutQuad,
      ),
    )..addListener(() {
      state.jigsawTopValue.value = state.jigsawAnimation.value;
    })..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        state.tipsWord.value = "哇我就知道你可以的！对你的崇拜+11111";
        startJigsawOpacityAnimation();
      }
    });
  }

  /// 启动上移动画
  void startJigsawAnimation() {
    AudioPlayerUtil.play('audio/already_month_jigsaw/already_month_jigsaw.mp3');
    state.jigsawAnimationController.forward();
  }

  /// --------------------------------------------------拼图布局隐藏动画相关
  /// 初始化拼图布局隐藏动画
  void initJigsawOpacityAnimation() {
    state.jigsawOpacityAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.jigsawOpacityAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: state.jigsawOpacityAnimationController,
        curve: Curves.easeInOutQuad,
      ),
    )..addListener(() {
      state.jigsawOpacityValue.value = state.jigsawOpacityAnimation.value;
    })..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startMaskOpacityAnimation();
        startRotateAnimation();
      }
    });
  }

  /// 启动拼图布局隐藏动画
  void startJigsawOpacityAnimation() {
    state.jigsawOpacityAnimationController.forward();
  }

  /// --------------------------------------------------遮罩布局显示动画相关
  /// 初始化遮罩布局显示动画
  void initMaskOpacityAnimation() {
    state.maskOpacityAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    state.maskOpacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: state.maskOpacityAnimationController,
        curve: Curves.easeInOutQuad,
      ),
    )..addListener(() {
      state.maskOpacityValue.value = state.maskOpacityAnimation.value;
    });
  }

  /// 启动遮罩布局显示动画
  void startMaskOpacityAnimation() {
    state.maskOpacityAnimationController.forward();
  }

  /// --------------------------------------------------旋转背景图动画相关
  /// 初始化旋转背景图动画
  void initRotateAnimation() {
    state.rotateAnimationController = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Get.toNamed(Routes.alreadMonthOpenGiftPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
      }
    });
  }

  /// 启动旋转背景图动画
  void startRotateAnimation() {
    state.rotateAnimationController.forward();
  }

  /// --------------------------------------------------其他
  /// 返回
  void back() {
    fireGlobalEvent(FullMonthCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 拖动完成
  void onDragEnded(int index) async {
    state.completeFixIndexList.add(index);
    state.completeFixIndexList.refresh();
    if(state.completeFixIndexList.length == 3){
      startJigsawAnimation();
    }
  }

  /// 开始拖动
  void onDragStarted(int piece) {
    state.showGuide.value = false;
    stopAutoFingerAnimation();
  }

  /// 点击拼图
  void onClickFix(){
    state.showGuide.value = true;
    state.isStartFix.value = true;
    startPeriodicTask();
  }
}
