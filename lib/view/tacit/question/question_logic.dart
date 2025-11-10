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
import 'question_state.dart';

class QuestionLogic extends GetxController {
  final QuestionState state = QuestionState();
  final userCenter = Get.find<UserManager>();
  var targetCode = "";

  @override
  void onInit() {
    super.onInit();

    targetCode = userCenter.user?.other_user?.code ?? "";

    // 刷新列表数据
    state.refreshSubscription =
        App.eventBus.on<QuestionPageRefreshEvent>().listen((event) async {
          await onQuestionRefresh();
          state.questionScrollController.jumpTo(0);
        });
  }

  @override
  void onClose() {
    super.onClose();
    state.refreshSubscription.cancel();
    state.refreshController.dispose();
    state.questionScrollController.dispose();
  }

  /// 获取你问我猜列表
  doHttpGetQuestionListToPage() {
    Api.post((client) {
      return client.listMikaTacitQuestions(state.questionPageNum.value, state.questionPageSize);
    }).then((result) async {
      if (state.questionPageNum.value == 1) {
        state.questionBeanList.value = result?.items ?? [];
        state.refreshController.refreshCompleted(resetFooterState: true);
      } else {
        if (result!.items!.isNotEmpty) {
          state.questionBeanList.addAll(result.items!);
          state.refreshController.loadComplete();
        } else {
          state.refreshController.loadNoData();
        }
      }
      state.questionBeanList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 你问我猜下拉刷新
  onQuestionRefresh() async {
    App.eventBus.fire(RefreshTacitEvent());
    state.questionPageNum.value = 1;
    await doHttpGetQuestionListToPage();
  }

  /// 你问我猜上拉加载
  onQuestionLoad() async {
    state.questionPageNum.value = state.questionPageNum.value += 1;
    await doHttpGetQuestionListToPage();
  }

  /// 获取发起人
  String getQuestionSetUserName(int index) {
    var name = "";
    if(userCenter.user?.code == state.questionBeanList[index].userCode){
      name = userCenter.user?.name ?? "";
    }else{
      name = userCenter.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getQuestionAnswerUserName(int index) {
    var name = "";
    if(userCenter.user?.code == state.questionBeanList[index].userCode){
      name = userCenter.user?.other_user?.name ?? "";
    }else{
      name = userCenter.user?.name ?? "";
    }
    return name;
  }

  /// 发送消息
  void sendMessage(String word) async {
    openChat(parameters: {"msg": word});
  }
}
