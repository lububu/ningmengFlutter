import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_match_release_state.dart';

class MineMatchReleaseLogic extends MineBaseGetxContrller {
  final MineMatchReleaseState state = MineMatchReleaseState();
  FocusNode focusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
  }

  @override
  dispose() {
    focusNode.dispose();
    super.dispose();
  }

  ///解除绑定接口
  void unBindMika(Function success) {
    //再弹个确认弹窗

    final userCenter = Get.find<UserManager>();
    final otherCode = userCenter.user?.other_user?.code ?? '';
    debugPrint(userCenter.user?.other_user?.code ?? '');
    Api.post((client) {
      return client.unBindMika(otherCode);
    }).then((v) async {
      success();
      // MyToastUtil.showFormalToast('解除绑定成功辣~');
      //发送解绑消息给对方
      await MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_BIND_SUCCESS,
          targetCode: otherCode);

      globalStoreData.toDayTaskList.clear();
      //解除绑定 调用这个
      userCenter.syncAllData(updateUserInfo: true);
      // onBackClick();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
