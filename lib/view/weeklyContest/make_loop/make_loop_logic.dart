import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../core/audio/audio_player_util.dart';
import 'make_loop_state.dart';

class MakeLoopLogic extends GetxController with SingleGetTickerProviderMixin {
  final MakeLoopState state = MakeLoopState();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      state.designMakeBeanList.value = Get.arguments['designMakeBeanList'] ?? [];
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
        setGrade();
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
        Future.delayed(const Duration(milliseconds: 1000), () {
          // 移动到下一个项目
          _moveToNextItem();
        });
      }
    });
  }

  /// 移动到下一个项目
  void _moveToNextItem() {
    print('开始移动到下一个项目，当前索引: ${state.loopIndex.value}');

    // 隐藏当前家具信息
    state.isShowFurnitureInfo.value = false;
    state.isShowTwoLottie.value = false;

    Future.delayed(const Duration(milliseconds: 600), () {
      // 检查是否已经循环完所有元素
      if (state.loopIndex.value >= state.designMakeBeanList.length - 1) {
        print('所有元素播放完毕，关闭页面');
        Get.back(result: true);
        return;
      }

      // 更新循环下标
      state.loopIndex.value = state.loopIndex.value + 1;
      print('更新索引为: ${state.loopIndex.value}');

      // 关键修复：先更新等级对应的动画URL
      setGrade();

      // 重置动画控制器状态
      state.twoAnimationController.reset();
      state.furnitureScaleController.reset();

      // 重新显示并启动动画
      state.isShowTwoLottie.value = true;
      state.isShowFurnitureInfo.value = true;
      state.twoAnimationController.forward();
      state.furnitureScaleController.forward();

      // 播放新项目的音效
      playSound();
    });
  }

  /// 初始化家具缩放动画
  void initFurnitureScaleAnimation() {
    state.furnitureScaleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    state.furnitureScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: state.furnitureScaleController,
        curve: Curves.elasticOut,
      ),
    );
  }

  /// 播放对应音效
  void playSound() {
    if (state.loopIndex.value >= state.designMakeBeanList.length) return;

    String sound = '';
    switch(state.designMakeBeanList[state.loopIndex.value].grade) {
      case 1:
        sound = 'audio/workshop/r/r.mp3';
        break;
      case 2:
        sound = 'audio/workshop/sr/sr.mp3';
        break;
      case 3:
        sound = 'audio/workshop/ssr/ssr.mp3';
        break;
    }

    if (sound != '') {
      AudioPlayerUtil.play(sound);
    }
  }

  /// 家具等级赋值 - 根据当前loopIndex设置对应的动画
  void setGrade() {
    if (state.loopIndex.value < state.designMakeBeanList.length) {
      final currentItem = state.designMakeBeanList[state.loopIndex.value];
      print('设置等级动画: 索引=${state.loopIndex.value}, 等级=${currentItem.grade}');

      switch(currentItem.grade) {
        case 1:
          state.twoLottieUrl.value = 'assets/lottie/raffle/r/data.json';
          break;
        case 2:
          state.twoLottieUrl.value = 'assets/lottie/raffle/sr/data.json';
          break;
        case 3:
          state.twoLottieUrl.value = 'assets/lottie/raffle/ssr/data.json';
          break;
        default:
          state.twoLottieUrl.value = 'assets/lottie/raffle/r/data.json';
      }
      print('设置的动画URL: ${state.twoLottieUrl.value}');
    }
  }
}