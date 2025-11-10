import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_permission_privacy_state.dart';

import '../../core/utils/my_sp_util.dart';

class MinePermissionsLogic extends MineBaseGetxContrller {
  final MinePermissionsState state = MinePermissionsState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    if(Platform.isIOS){
      state.isIOS.value = true;
    }

    final isRecommend = MySPUtil.get("is_recommend");
    state.isRecommend.value = isRecommend;
  }

  /// 开关个性化推荐
  void changeRecommend() {
    MySPUtil.set("is_recommend", !state.isRecommend.value);
    state.isRecommend.value = !state.isRecommend.value;
  }
}
