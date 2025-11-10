import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../app.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import 'draw_state.dart';

class DrawLogic extends GetxController {
  final DrawState state = DrawState();
  final userCenter = Get.find<UserManager>();
  var targetCode = "";

  @override
  void onInit() {
    super.onInit();
    // 刷新列表数据
    state.refreshSubscription =
        App.eventBus.on<PaintingPageRefreshEvent>().listen((event) async {
          await onPictureRefresh();
          state.drawScrollController.jumpTo(0);
        });
  }

  @override
  void onClose() {
    super.onClose();
    state.refreshController.dispose();
    state.drawScrollController.dispose();
    targetCode = userCenter.user?.other_user?.code ?? "";
    state.refreshSubscription.cancel();
  }

  /// 获取你画我猜列表
  doHttpGetPictureListToPage() {
    Api.post((client) {
      return client.listMikaTacitPicture(state.picturePageNum.value, state.picturePageSize);
    }).then((result) async {
      if (state.picturePageNum.value == 1) {
        state.pictureBeanList.value = result?.items ?? [];
        state.refreshController.refreshCompleted(resetFooterState: true);
      } else {
        if (result!.items!.isNotEmpty) {
          state.pictureBeanList.addAll(result.items!);
          state.refreshController.loadComplete();
        } else {
          state.refreshController.loadNoData();
        }
      }
      state.pictureBeanList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 你画我猜下拉刷新
  onPictureRefresh() async {
    App.eventBus.fire(RefreshTacitEvent());
    state.picturePageNum.value = 1;
    await doHttpGetPictureListToPage();
  }

  /// 你画我猜上拉加载
  onPictureLoad() async {
    state.picturePageNum.value = state.picturePageNum.value += 1;
    await doHttpGetPictureListToPage();
  }

  /// 发送消息
  void sendMessage(String word) async {
    openChat(parameters: {"msg": word});
  }

  /// 获取发起人
  String getQuestionSetUserName(int index) {
    var name = "";
    if(userCenter.user?.code == state.pictureBeanList[index].userCode){
      name = userCenter.user?.name ?? "";
    }else{
      name = userCenter.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getQuestionAnswerUserName(int index) {
    var name = "";
    if(userCenter.user?.code == state.pictureBeanList[index].userCode){
      name = userCenter.user?.other_user?.name ?? "";
    }else{
      name = userCenter.user?.name ?? "";
    }
    return name;
  }
}
