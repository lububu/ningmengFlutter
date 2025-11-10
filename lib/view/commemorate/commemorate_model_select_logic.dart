import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/commemorate/commemorate_a_base_logic.dart';
import 'package:mika/view/commemorate/commemorate_model_select_state.dart';

class CommemorateSelectModelLogic extends CommemorateBaseGetxContrller {
  final CommemorateSelectModelState state = CommemorateSelectModelState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    // 获取 arguments 参数
    final args = Get.arguments;
    state.numberCommemorate = args;
  }
}
