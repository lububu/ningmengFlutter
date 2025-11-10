import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/collection_extention.dart';
import '../../main.dart';
import '../../net/api.dart';
import 'state.dart';

class FishStoreLogic extends GetxController {
  final FishStoreState state = FishStoreState();

  @override
  void onInit() {
    super.onInit();
    if(Get.arguments != null){
      state.pageIndex.value = Get.arguments['index'] ?? 0;
      state.frontEntranceName.value = Get.arguments['entranceName'] ?? '其他弹窗顶部';
    }
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.pageController = PageController(initialPage: state.pageIndex.value);
    state.tipsWord.value = [
      "小鱼干、钻石和所有家具是你们的共同财产哦",
      "完成Mika任务清单可以获取更多小鱼干和钻石",
      "若认为小鱼干、钻石数量不对时，可以来商店看流水哦",
      "暂时只支持查看7天的流水哦"
    ].random();



    doHttpCurrentActivityGoods();
  }

  @override
  void onClose() {
    state.pageController.dispose();
    super.onClose();
  }

  /// 切换tab
  void onCheckTab(int index) {
    if (globalStoreData.isChildWheelSpinning.value) {
      return;
    }

    state.pageIndex.value = index;
    state.pageController.jumpToPage(index);
  }

  /// 切换Tab状态更新
  void onCheckTabToPage(int index) {
    state.pageIndex.value = index;
  }

  /// 获取图纸列表
  doHttpCurrentActivityGoods() {
    Api.post((client) {
      return client.currentActivityGoods();
    }).then((result) async {
      if (result == null) return;
      state.blueprintImg.value = result.theme?.ticketImg ?? '';
      state.blueprintCount.value = result.coupon ?? 0;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
