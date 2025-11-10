import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../app.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import 'performance_view_state.dart';

class PerformanceViewLogic extends GetxController {
  final PerformanceViewState state = PerformanceViewState();
  final userManager = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    // 刷新列表数据
    state.refreshSubscription =
        App.eventBus.on<PerformancePageRefreshEvent>().listen((event) async {
          await onPerformRefresh();
          state.performanceScrollController.jumpTo(0);
        });
  }

  @override
  void onClose() {
    super.onClose();
    state.refreshController.dispose();
    state.performanceScrollController.dispose();
    state.refreshSubscription.cancel();
  }

  /// 获取你演我猜列表
  doHttpGetTacitPerformListToPage() {
    Api.post((client) {
      return client.listMikaTacitPerform(
          state.performPageNum.value, state.performPageSize);
    }).then((result) async {
      if (state.performPageNum.value == 1) {
        state.tacitPerformBeanList.value = result?.items ?? [];
        state.refreshController.loadComplete();
        state.refreshController.refreshToIdle();
      } else {
        if (result!.items!.isNotEmpty) {
          state.tacitPerformBeanList.addAll(result.items!);
          state.refreshController.loadComplete();
        } else {
          state.refreshController.loadNoData();
        }
      }
      state.tacitPerformBeanList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 你演我猜下拉刷新
  onPerformRefresh() async {
    App.eventBus.fire(RefreshTacitEvent());
    state.performPageNum.value = 1;
    await doHttpGetTacitPerformListToPage();
  }

  /// 你演我猜上拉加载
  onPerformLoad() async {
    state.performPageNum.value = state.performPageNum.value += 1;
    await doHttpGetTacitPerformListToPage();
  }

  /// 获取发起人
  String getQuestionSetUserName(int index) {
    var name = "";
    if(userManager.user?.code == state.tacitPerformBeanList[index].userCode){
      name = userManager.user?.name ?? "";
    }else{
      name = userManager.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getQuestionAnswerUserName(int index) {
    var name = "";
    if(userManager.user?.code == state.tacitPerformBeanList[index].userCode){
      name = userManager.user?.other_user?.name ?? "";
    }else{
      name = userManager.user?.name ?? "";
    }
    return name;
  }
}
