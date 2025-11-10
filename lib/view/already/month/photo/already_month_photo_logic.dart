import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../route/Routes.dart';
import 'already_month_photo_state.dart';

class AlreadyMonthPhotoLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyMonthPhotoState state = AlreadyMonthPhotoState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    initPeachHeartAnimation();
  }

  @override
  void onClose() {
    print('满月关闭页面---照片墙');
    state.peachHeartAnimationController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------桃心文案动画相关
  /// 初始化桃心文案动画
  void initPeachHeartAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      state.peachHeartAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      )..forward();

      state.peachHeartAnimation = Tween<double>(begin: 0, end: 1)
          .animate(state.peachHeartAnimationController)
        ..addListener(() {
          state.peachHeartOpacity.value = state.peachHeartAnimation.value;
        });

      state.peachHeartAnimation.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          startPeachHeartAnimation();
        }
      });
    });
  }

  /// --------------------------------------------------其他
  /// 启动第二个云朵文字动画
  void startPeachHeartAnimation() {
    state.startPeachHeartAnimation.value = true;
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullMonthCompleteEvent(false));
    // Get.offAllNamed(Routes.home);
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 跳过和下一页
  void onClickClose() {
    Get.toNamed(Routes.alreadyMonthJigsawPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
  }
}
