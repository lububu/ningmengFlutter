import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/view/mine/data/mine_feedback_data.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:mika/view/mine/mine_feedback_state.dart';

import '../../user/user_center.dart';

class MineFeedBackLogic extends MineBaseGetxContrller {
  final MineFeedBackState state = MineFeedBackState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    _requestFeedBackList();
  }

  /// 下拉加载
  onRefresh() async {
    state.page.value = state.page.value += 1;
    await _requestFeedBackList();
    state.easyRefreshController.finishRefresh(IndicatorResult.success);
  }

  Future<void> _requestFeedBackList() async {
    await Api.post((client) {
      return client.requestFeedbackList(state.page.value, state.size.value);
    }).then((v) {
      final anotherList = (v?.items ?? []).reversed.toList();
      if (anotherList.isEmpty) {
        state.easyRefreshController.finishLoad(IndicatorResult.noMore);
        return;
      }
      state.easyRefreshController.resetHeader();
      state.feedbackList.value = [...anotherList, ...state.feedbackList.value];
      if (state.page.value == 1) {
        //添加一个延迟
        Future.delayed(Duration(milliseconds: 50), () {
          state.scrollController
              .jumpTo(state.scrollController.position.maxScrollExtent);
        });
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  ///添加反馈
  void addFeedBack(String text) {
    Api.post((client) {
      return client.addFeedback(text);
    }).then((v) {
      state.feedbackList.value = [
        ...state.feedbackList.value,
        ...[
          MineFeedBackItemsData(
            id: 0,
            user_id: 0,
            text: text,
            type: 1,
            channel: '',
            model: '',
            create_time: '',
          )
        ]
      ];

      state.scrollController
          .jumpTo(state.scrollController.position.maxScrollExtent);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      // onBackClick();
    });
  }
}
