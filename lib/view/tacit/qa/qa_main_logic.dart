import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../app.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import 'qa_main_state.dart';

class QaMainLogic extends GetxController {
  final QaMainState state = QaMainState();

  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    state.targetCode.value = userCenter.user?.other_user?.code ?? "";

    /*state.subscription =
        App.eventBus.on<QaMainRefreshEvent>().listen((event) {
          onRefresh();
          state.listController.animateTo(
            0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
          );
        });*/

    doHttpToTacitQuestionsList();
  }

  @override
  void onClose() {
    // state.subscription.cancel();
    super.onClose();
  }

  /// 获取默契问答列表
  doHttpToTacitQuestionsList() {
    Api.post((client) {
      return client.listMikaTacitQuestions(state.page.value, state.size.value);
    }).then((result) async {
      if (state.page.value == 1) {
        state.tacitQuestionsList.value = result?.items ?? [];
      } else {
        if (result!.items!.isNotEmpty) {
          state.tacitQuestionsList.value.addAll(result.items!);
          state.easyRefreshController.finishLoad();
        } else {
          state.easyRefreshController.finishLoad(IndicatorResult.success);
        }
      }
      state.tacitQuestionsList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 下拉刷新
  onRefresh() async {
    state.page.value = 1;
    await doHttpToTacitQuestionsList();
    state.easyRefreshController.finishRefresh(IndicatorResult.success);
    state.easyRefreshController.resetFooter();
  }

  /// 上拉加载
  onLoad() async {
    state.page.value = state.page.value += 1;
    await doHttpToTacitQuestionsList();
  }

  /// 去出题
  toSetQuestion() {
    Get.toNamed(Routes.qaSetQuestion)?.then((result) {
      if (result == 'refresh') {
        onRefresh();
        state.listController.jumpTo(0);
      }
    });
  }

  /// 发送消息
  void sendMessage(String word) async {
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.private,
      state.targetCode.value,
      null,
      'word',
    );
    if (message == null) {
      MyToastUtil.showFormalToast("消息发送失败");
      return;
    }
    openChat(parameters: {"msg": word});
  }
}
