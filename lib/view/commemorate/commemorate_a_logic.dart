import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/event/home_refresh_event.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/commemorate/commemorate_a_base_logic.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';

import 'commemorate_a_state.dart';

class CommemorateLogic extends CommemorateBaseGetxContrller {
  final CommemorateState state = CommemorateState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    state.subscription =
        App.eventBus.on<CommemorateRefreshEvent>().listen((event) {
      _refreshData();
    });

    //请求纪念日
    requestCommemorateList();
  }

  ///请求纪念日列表
  Future<void> requestCommemorateList() async {
    await Api.post((client) {
      return client.requestAnniversaryList();
    }).then((v) {
      final aoutList = v?.items ?? [];
      state.commemorateList.value = aoutList;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  ///删除纪念日
  Future<void> deleteCommemorate(int id) async {
    if (id == 0) {
      return;
    }

    await Api.post((client) {
      return client.deleteAnniversary(id);
    }).then((v) {
      state.commemorateList.value.removeWhere((e) => e.id == id);
      state.commemorateList.refresh();
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_FRESH_COMMEMORATE);
      MyToastUtil.showFormalToast('删除成功辣~');
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  void _refreshData() {
    requestCommemorateList();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    state.subscription.cancel();
  }
}
