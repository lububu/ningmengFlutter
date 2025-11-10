import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import 'weekly_contest_main_state.dart';

class WeeklyContestMainLogic extends GetxController {
  final WeeklyContestMainState state = WeeklyContestMainState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    if (Get.arguments != null) {
      state.pageName.value = Get.arguments["pageName"] ?? "";
      state.competitionList.value = Get.arguments["competitionList"] ?? [];
    }
  }

  @override
  void onReady() {
    super.onReady();
    initPage();
  }

  @override
  void onClose() {
    super.onClose();
    state.pageController.dispose();
  }

  /// 初始化页面
  void initPage() {
    if(state.competitionList.length > 1){
      if(state.pageName.value != 'design'){
        state.currentIndex.value = 1;
        state.pageController.jumpToPage(1);
      }
    }
  }

  /// 切换tab
  void changeTab(int index) {
    state.currentIndex.value = index;
    state.pageController.jumpToPage(index);
  }

}
