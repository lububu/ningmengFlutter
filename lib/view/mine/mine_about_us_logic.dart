import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_about_us_state.dart';

class MineAboutUsLogic extends MineBaseGetxContrller {
  final MineAboutUsState state = MineAboutUsState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
  }
}
