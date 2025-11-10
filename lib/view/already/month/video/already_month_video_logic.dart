import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import 'already_month_video_state.dart';

class AlreadyMonthVideoLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyMonthVideoState state = AlreadyMonthVideoState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    doHttpGetMikaFootstepByTime();

  }

  @override
  onClose() {
    print('满月关闭页面---录像带');
    state.viewAnimationController.dispose();
    state.nextPageButAnimationController.dispose();
    state.pageController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------整体布局动画相关
  /// 初始化整体布局动画
  void initViewAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      state.viewAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      )..forward();

      state.viewAnimation = Tween<double>(begin: 0, end: 1)
          .animate(state.viewAnimationController)
        ..addListener(() {
          state.viewOpacity.value = state.viewAnimation.value;
        });

      state.viewAnimation.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          showNextPageBut();
          startTextAnimation();
          startPageViewAnimation();
        }
      });
    });
  }

  /// --------------------------------------------------下一页按钮动画相关
  /// 初始化下一页按钮动画
  void initNextPageButAnimation() {
    state.nextPageButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.nextPageButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.nextPageButAnimationController)
      ..addListener(() {
        state.nextPageButOpacity.value = state.nextPageButAnimation.value;
      });
  }

  /// 显示下一页按钮
  void showNextPageBut() {
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (state.nextPageButAnimationController.isAnimating) return;
      state.nextPageButAnimationController.forward();
    });
  }

  /// --------------------------------------------------其他
  /// 获取mika历史随机足迹
  void doHttpGetMikaFootstepByTime(){
    Api.post((client) {
      return client.listMikaFootstepByTime(state.mikaFestivalItem.value!.time!);
    }).then((result) async {
      state.footprintList.value = result?.items ?? [];
      initViewAnimation();
      initNextPageButAnimation();
    });
  }

  /// 启动文字动画
  void startTextAnimation() {
    state.showText.value = true;
    state.textAnimation.value = true;
  }

  /// 启动PageView滑动动画
  void startPageViewAnimation() {
    state.pageController.animateToPage(
      state.footprintList.length - 1,
      duration: const Duration(seconds: 2),
      curve: Curves.linear,
    );
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullMonthCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 跳过和下一页
  void onClickClose() {
    Get.toNamed(Routes.alreadyMonthAlbumPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
  }
}
