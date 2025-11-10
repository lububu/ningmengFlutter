import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_log_out_user_state.dart';
import 'dart:async';

import '../../core/utils/my_toast_util.dart';
import '../../net/api.dart';
import '../../user/user_center.dart';

class MineLogOutUserLogic extends MineBaseGetxContrller {
  final MineLogOutUserState state = MineLogOutUserState();
  final userCenter = Get.find<UserManager>();
  // 定义计时器变量
  late Timer _timer;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    // 启动计时器，每秒更新一次
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.btnTime.value < 1) {
        return;
      }
      state.btnTime.value = state.btnTime.value - 1;
    });
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }

  ///注销
  void logoff() {
    Api.post((client) {
      return client.logoff();
    }).then((value) async {
      MyToastUtil.showFormalToast('注销成功~');
      userCenter.logOut();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
