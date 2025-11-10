import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import 'already_month_album_state.dart';

class AlreadyMonthAlbumLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyMonthAlbumState state = AlreadyMonthAlbumState();
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    state.firstCloudStrs.insert(0, formatDate());

    doHttpGetMikaFootstepByTime();

    initNextPageButAnimation();
  }

  @override
  void onReady() {
    super.onReady();
    showFirstPhotoToCloud();
  }

  @override
  void onClose() {
    print('满月关闭页面---相册');
    state.firstPhotoToCloudAnimationController.dispose();
    state.photoToSecondCloudAnimationController.dispose();
    state.nextPageButAnimationController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------第一张照片和第一个云朵动画相关
  /// 初始化第一张照片和第一个云朵动画
  void initFirstPhotoToCloudAnimation() {
    state.firstPhotoToCloudAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.firstPhotoToCloudAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.firstPhotoToCloudAnimationController)
      ..addListener(() {
        state.firstPhotoToCloudOpacity.value = state.firstPhotoToCloudAnimation.value;
      });

    state.firstPhotoToCloudAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startFirstCloudTextAnimation();
        Future.delayed(const Duration(milliseconds: 2000), () {
          state.cloudIndex.value = state.cloudIndex.value += 1;
          showSecondPhotoToCloud();
        });
      }
    });
  }

  /// 启动第一个云朵文字动画
  void startFirstCloudTextAnimation() {
    state.firstCloudTextAnimation.value = true;
  }

  /// 启动第一张照片和第一个云朵动画
  void showFirstPhotoToCloud() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      state.firstPhotoToCloudAnimationController.forward();
    });
  }

  /// --------------------------------------------------其他照片和第二个云朵动画相关
  /// 初始化其他照片和第二个云朵动画
  void initPhotoToSecondCloudAnimation() {
    state.photoToSecondCloudAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.photoToSecondCloudAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.photoToSecondCloudAnimationController)
      ..addListener(() {
        state.photoToSecondCloudOpacity.value = state.photoToSecondCloudAnimation.value;
      });

    state.photoToSecondCloudAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startSecondCloudTextAnimation();
        showNextPageBut();
      }
    });
  }

  /// 显示其他照片第二个云朵
  void showSecondPhotoToCloud() {
    state.photoToSecondCloudAnimationController.forward();
  }

  /// 启动第二个云朵文字动画
  void startSecondCloudTextAnimation() {
    state.secondCloudTextAnimation.value = true;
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
    Future.delayed(const Duration(milliseconds: 3000), () {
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
      state.footprintList.value = (result?.items ?? [])
          .where((item) => item.id != 1) // 过滤掉 id 为 1 的图片，防止和写死的第一张图片重复
          .toList();
      initFirstPhotoToCloudAnimation();
      initPhotoToSecondCloudAnimation();
    });
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullMonthCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 跳过和下一页
  void onClickClose() {
    Get.toNamed(Routes.alreadyMonthPhotoPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
  }

  /// 破壳时间转换
  String formatDate() {
    String date = userCenter.rxUser.value?.mika?.hatch_time?.substring(0, 10) ?? "";
    return date != "" ? date.replaceAllMapped(
        RegExp(r'^(\d{4})-(\d{2})-(\d{2})$'),
            (Match m) => '${m[1]}年${m[2]}月${m[3]}日'
    ) : "";
  }
}
