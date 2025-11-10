import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/diary/create/select_diary_state.dart';

import '../calendar/calendar_view.dart';

class SelectDiaryLogic extends GetxController {
  final SelectDiaryState state = SelectDiaryState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    state.moodIndex.value = (Get.arguments != null) ? (Get.arguments["moodIndex"] ?? "") : "";
    state.date.value = (Get.arguments != null) ? (Get.arguments["date"] ?? "") : "";
    state.source.value = (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";

    if (state.moodIndex.value.isNotEmpty) {
      onMoodClick(int.parse(state.moodIndex.value));
    }
  }

  @override
  void onClose() {
    super.onClose();
    state.isDisposed.value = true;
  }

  //平静点击 1平静 2愉快 3疲倦 4幸福 5难过 6烦躁 7开心
  void onMoodClick(int type) {
    state.stateType.value = type;
    state.showAnimation.value = true;
  }

  //动画执行完毕后
  void onAnimationEnd() {
    // 加入延迟
    Future.delayed(const Duration(milliseconds: 1400), () {
      // 关键修复：跳转前检查页面是否已被销毁
      if (state.isDisposed.value || !Get.isRegistered<SelectDiaryLogic>()) return;

      // 构建最终传递参数
      final parameters = <String, String>{};
      // 如果date不为空，添加到参数中
      if (state.date.value.isNotEmpty) {
        parameters['date'] = state.date.value;
      }
      if(state.source.value == "remind"){
        parameters['source'] = state.source.value;
      }
      parameters['moodIndex'] = state.stateCreateStr;
      // 跳转到创建日记页面
      Get.offNamed(Routes.createDiary, arguments: parameters);
    });
  }
}
