import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_account_security_state.dart';

class MineAccountSecurityLogic extends MineBaseGetxContrller {
  final MineAccountSecurityState state = MineAccountSecurityState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
  }
}
