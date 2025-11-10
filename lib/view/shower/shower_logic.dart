import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/utils/Analytics.dart';
import '../../user/user_center.dart';
import 'shower_state.dart';

class ShowerLogic extends GetxController with GetTickerProviderStateMixin{
  final ShowerState state = ShowerState();

  /// 刷子自动滑动动画
  AnimationController? autoSlideController;
  Animation<Offset>? autoSlideAnimation;

  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("bath_im");
    _startPeriodicTask();

    // 初始化动画控制器
    state.controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    // 定义回弹动画曲线
    state.offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: state.controller!,
      curve: Curves.elasticOut, // 弹性回弹效果
    ));

    // 新增自动滑动动画初始化
    autoSlideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 动画总时长
    );

    autoSlideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -30), // 向上滑动30像素
    ).animate(
      CurvedAnimation(
        parent: autoSlideController!,
        curve: Curves.easeInOutQuad,
      ),
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if(autoSlideController != null){
          autoSlideController?.reverse(); // 播放完成后自动回弹
        }
      }
    });
  }

  @override
  void onClose() {
    state.isControllerDisposed.value= true;

    if(state.controller != null){
      state.controller?.stop();
      state.controller?.dispose();
    }

    if(autoSlideController != null){
      autoSlideController?.stop();
      autoSlideController?.dispose();
    }

    if(state.promptTimer != null){
      state.promptTimer?.cancel();
    }

    super.onClose();
  }

  /// 开始滑动
  void handlePanStart(DragStartDetails details) {
    state.isFirstTime.value = false;
    state.isClean.value = true;
    state.isSliding.value = true;

    // 中断自动动画并重置
    if(autoSlideController != null){
      autoSlideController?.stop();
      autoSlideController?.reset();
    }

    if(state.slidingTimer != null){
      state.slidingTimer?.cancel();
    }

    // 停止回弹动画并重置dragOffset
    if(state.controller != null){
      state.controller?.stop();
    }

    state.dragOffset.value = Offset.zero;
    state.startOffset.value = details.globalPosition;
    _startCountdown();

  }

  /// 滑动中
  void handlePanUpdate(DragUpdateDetails details) {
    state.dragOffset.value += details.delta;
  }

  /// 滑动结束
  void handlePanEnd(DragEndDetails details) {
    state.isClean.value = false;
    state.isSliding.value = false;

    // 停止回弹动画
    if (state.controller != null && !state.isControllerDisposed.value) {
      state.controller?.forward(from: 0).then((_) {
        if (!state.isControllerDisposed.value) {
          state.dragOffset.value = Offset.zero;
        }
      });
    }

    // 停止计时器（保留当前进度）
    if(state.slidingTimer != null){
      state.slidingTimer?.cancel();
    }
  }

  /// 开始计时
  void _startCountdown() {
    // 启动新的滑动计时器（每100ms更新）
    state.slidingTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (state.isSliding.value) {
        // 累加时间（0.1秒）
        state.totalElapsedTime.value += 0.1;

        // 计算进度（10秒填满）
        state.progress.value = state.totalElapsedTime.value / 10;

        // 检查是否完成
        if (state.totalElapsedTime.value >= 10) {
          _completeCleaning();
          timer.cancel();
        }
      } else {
        timer.cancel();
      }
    });
  }

  /// 洗澡完成
  void _completeCleaning() {
    state.progress.value = 1.0;
    state.mikaStatus.value = 1;
    state.isClean.value = false;
    state.isSliding.value = false;

    // 4秒后返回
    Future.delayed(const Duration(seconds: 4), () => Get.back(result: "success"));
  }

  /// 启动周期性任务
  void _startPeriodicTask() {
    state.promptTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.isControllerDisposed.value) {
        timer.cancel(); // 如果已释放，取消定时器
        return;
      }

      state.promptCounter.value++;
      if (!state.isClean.value) {
        if (autoSlideController != null && !autoSlideController!.isAnimating && !state.isControllerDisposed.value) {
          autoSlideController?.forward();
        }
      }
    });
  }

}
