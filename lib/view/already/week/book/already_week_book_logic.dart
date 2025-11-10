import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import 'already_week_book_state.dart';

class AlreadyWeekBookLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyWeekBookState state = AlreadyWeekBookState();
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    doHttpGetMikaFootstepByTime();

    initPageTurningLottieAnimation();
    initClosePageLottieAnimation();

    initBookAnimation();

    initFirstPageAnimation();
    initSecondPageAnimation();
    initThirdPageAnimation();
    initFourthPageAnimation();
    initFifthPageAnimation();

    initFirstButAnimation();
    initSecondButAnimation();
    initThirdButAnimation();
    initFourthButAnimation();
    initFifthButAnimation();
  }

  @override
  void onClose() {
    print('满周关闭页面---手账');
    state.pageTurningAnimationController.dispose();
    state.closeBookAnimationController.dispose();

    state.bookAnimationController.dispose();

    state.firstPageAnimationController.dispose();
    state.secondPageAnimationController.dispose();
    state.thirdPageAnimationController.dispose();
    state.fourthPageAnimationController.dispose();
    state.fifthPageAnimationController.dispose();

    state.firstButAnimationController.dispose();
    state.secondButAnimationController.dispose();
    state.thirdButAnimationController.dispose();
    state.fourthButAnimationController.dispose();
    state.fifthButAnimationController.dispose();
    super.onClose();
  }


  /// --------------------------------------------------翻页Lottie动画相关
  /// 初始化翻页Lottie动画
  void initPageTurningLottieAnimation() {
    state.pageTurningAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    state.pageTurningAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        state.pageTurningAnimationController.reset();
        state.isClickPageTurning.value = false;
        state.currentPage.value++;
        showPageContent();
        showPageTurningButton();
      }
    });
  }

  /// 翻页
  void onClickPageTurning(int index) {
    if (state.pageTurningAnimationController.isAnimating) return;
    state.isClickPageTurning.value = true;
    showPageTurningAnimation();
  }

  /// 启动翻页动画
  void showPageTurningAnimation() {
    state.pageTurningAnimationController.forward();
  }

  /// --------------------------------------------------关书Lottie动画相关
  /// 初始化关书Lottie动画
  void initClosePageLottieAnimation() {
    state.closeBookAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    state.closeBookAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          Get.toNamed(Routes.alreadyWeekWishPage, arguments: {"mikaFestivalItem": state.mikaFestivalItem.value});
        });
      }
    });
  }

  /// 合上书本
  void onClickCloseBook() {
    state.isClickCloseBook.value = true;
    state.closeBookAnimationController.forward();
  }

  /// --------------------------------------------------书本渐显动画相关
  /// 初始化书本动画
  void initBookAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      state.bookAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      )..forward();

      state.bookAnimation = Tween<double>(begin: 0, end: 1)
          .animate(state.bookAnimationController)
        ..addListener(() {
          state.bookOpacity.value = state.bookAnimation.value;
        });

      state.bookAnimation.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          showPageContent();
        }
      });
    });
  }

  /// --------------------------------------------------第一页渐显动画相关
  /// 初始化第一页动画
  void initFirstPageAnimation() {
    state.firstPageAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.firstPageAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.firstPageAnimationController)
      ..addListener(() {
        state.firstPageOpacity.value = state.firstPageAnimation.value;
      });

    state.firstPageAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showPageTurningButton();
      }
    });
  }

  /// --------------------------------------------------第二页渐显动画相关
  /// 初始化第二页动画
  void initSecondPageAnimation() {
    state.secondPageAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.secondPageAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.secondPageAnimationController)
      ..addListener(() {
        state.secondPageOpacity.value = state.secondPageAnimation.value;
      });

    state.secondPageAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showPageTurningButton();
      }
    });
  }

  /// --------------------------------------------------第三页渐显动画相关
  /// 初始化第三页动画
  void initThirdPageAnimation() {
    state.thirdPageAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.thirdPageAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.thirdPageAnimationController)
      ..addListener(() {
        state.thirdPageOpacity.value = state.thirdPageAnimation.value;
      });

    state.thirdPageAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showPageTurningButton();
      }
    });
  }

  /// --------------------------------------------------第四页渐显动画相关
  /// 初始化第四页动画
  void initFourthPageAnimation() {
    state.fourthPageAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.fourthPageAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.fourthPageAnimationController)
      ..addListener(() {
        state.fourthPageOpacity.value = state.fourthPageAnimation.value;
      });

    state.fourthPageAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showPageTurningButton();
      }
    });
  }

  /// --------------------------------------------------第五页渐显动画相关
  /// 初始化第五页动画
  void initFifthPageAnimation() {
    state.fifthPageAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    state.fifthPageAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.fifthPageAnimationController)
      ..addListener(() {
        state.fifthPageOpacity.value = state.fifthPageAnimation.value;
      });

    state.fifthPageAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showPageTurningButton();
      }
    });
  }

  /// --------------------------------------------------第一页翻页按钮渐显动画相关
  /// 初始化第一页翻页按钮动画
  void initFirstButAnimation() {
    state.firstButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.firstButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.firstButAnimationController)
      ..addListener(() {
        state.firstButOpacity.value = state.firstButAnimation.value;
      });
  }

  /// --------------------------------------------------第二页翻页按钮渐显动画相关
  /// 初始化第二页翻页按钮动画
  void initSecondButAnimation() {
    state.secondButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.secondButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.secondButAnimationController)
      ..addListener(() {
        state.secondButOpacity.value = state.secondButAnimation.value;
      });
  }

  /// --------------------------------------------------第三页翻页按钮渐显动画相关
  /// 初始化第三页翻页按钮动画
  void initThirdButAnimation() {
    state.thirdButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.thirdButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.thirdButAnimationController)
      ..addListener(() {
        state.thirdButOpacity.value = state.thirdButAnimation.value;
      });
  }

  /// --------------------------------------------------第四页翻页按钮渐显动画相关
  /// 初始化第四页翻页按钮动画
  void initFourthButAnimation() {
    state.fourthButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.fourthButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.fourthButAnimationController)
      ..addListener(() {
        state.fourthButOpacity.value = state.fourthButAnimation.value;
      });
  }

  /// --------------------------------------------------第五页翻页按钮渐显动画相关
  /// 初始化第五页翻页按钮动画
  void initFifthButAnimation() {
    state.fifthButAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    state.fifthButAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.fifthButAnimationController)
      ..addListener(() {
        state.fifthButOpacity.value = state.fifthButAnimation.value;
      });
  }

  /// --------------------------------------------------其他
  /// 获取mika历史随机足迹
  void doHttpGetMikaFootstepByTime(){
    Api.post((client) {
      return client.listMikaFootstepByTime(state.mikaFestivalItem.value!.time!);
    }).then((result) async {
      state.footprintList.value = result?.items ?? [];
    });
  }

  /// 显示页面内容
  void showPageContent() {
    switch(state.currentPage.value){
      case 0:
        state.firstPageAnimationController.forward();
        break;
      case 1:
        state.secondPageAnimationController.forward();
        break;
      case 2:
        state.thirdPageAnimationController.forward();
        break;
      case 3:
        state.fourthPageAnimationController.forward();
        break;
      case 4:
        state.fifthPageAnimationController.forward();
        break;
    }
  }

  /// 暂停页面显示
  void pausePageShow() {
    switch(state.currentPage.value){
      case 0:
        state.firstPageAnimationController.stop();
        break;
      case 1:
        state.secondPageAnimationController.stop();
        break;
      case 2:
        state.thirdPageAnimationController.stop();
        break;
      case 3:
        state.fourthPageAnimationController.stop();
        break;
      case 4:
        state.fifthPageAnimationController.stop();
        break;
    }
  }

  /// 显示翻页按钮
  void showPageTurningButton() {
    switch(state.currentPage.value){
      case 0:
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (state.firstButAnimationController.isAnimating) return;
          state.firstButAnimationController.forward();
        });
        break;
      case 1:
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (state.secondButAnimationController.isAnimating) return;
          state.secondButAnimationController.forward();
        });
        break;
      case 2:
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (state.thirdButAnimationController.isAnimating) return;
          state.thirdButAnimationController.forward();
        });
        break;
      case 3:
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (state.fourthButAnimationController.isAnimating) return;
          state.fourthButAnimationController.forward();
        });
        break;
      case 4:
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (state.fifthButAnimationController.isAnimating) return;
          state.fifthButAnimationController.forward();
        });
        break;
    }
  }

  /// 暂停翻页按钮显示
  void pausePageTurningButtonShow() {
    switch(state.currentPage.value){
      case 0:
        state.firstButAnimationController.stop();
        break;
      case 1:
        state.secondButAnimationController.stop();
        break;
      case 2:
        state.thirdButAnimationController.stop();
        break;
      case 3:
        state.fourthButAnimationController.stop();
        break;
      case 4:
        state.fifthButAnimationController.stop();
        break;
    }
  }

  /// 破壳时间转换
  String formatDate() {
    String date = userCenter.rxUser.value?.mika?.hatch_time?.substring(0, 10) ?? "";
    return date != "" ? date.replaceAllMapped(
        RegExp(r'^(\d{4})-(\d{2})-(\d{2})$'),
            (Match m) => '${m[1]}年${m[2]}月${m[3]}日'
    ) : "";
  }

  /// 获取对应的时间
  int getTime(String type) {
    var timeInt = 0;
    String date = userCenter.rxUser.value?.mika?.hatch_time?.substring(0, 10) ?? "";
    String str = date != "" ? date.replaceAllMapped(
        RegExp(r'^(\d{4})-(\d{2})-(\d{2})$'),
            (Match m) => '${m[1]}年${m[2]}月${m[3]}日'
    ) : "";
    switch(type){
      case "year":
        timeInt = int.parse(str.substring(0, 4));
      case "month":
        timeInt =  int.parse(str.substring(5, 7));
      case "day":
        timeInt =  int.parse(str.substring(8, 10));
    }
    return timeInt;
  }

  /// 获取指定月份的天数
  int getDaysInMonth() {
    return DateTime(getTime("year"), getTime("month") + 1, 0).day;
  }

  /// 返回
  void back() {
    fireGlobalEvent(FullWeekCompleteEvent(false));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 跳过
  void skip() {
    if(state.currentPage.value == 4){
      onClickCloseBook();
    }else{
      state.isClickPageTurning.value = true;
      pausePageShow();
      pausePageTurningButtonShow();
      showPageTurningAnimation();
    }
  }
}
