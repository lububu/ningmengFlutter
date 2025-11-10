import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/task_utils.dart';

import '../../../app.dart';
import '../../../bean/question_item_bean.dart';
import '../../../event/home_refresh_event.dart';
import '../../../main.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import 'day_qa_answer_state.dart';

class DayQaAnswerLogic extends GetxController {
  final DayQaAnswerState state = DayQaAnswerState();

  UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    state.dayStr.value = Get.arguments['dayStr'] ?? "";
    state.questionId.value = Get.arguments['questionId'] ?? "0";
    state.isFromDayQaMainNotPage.value =
        Get.arguments['isFromDayQaMainNotPage'] ?? "";
    state.source.value = Get.arguments["source"] ?? "";

    ssReportSSEEvent("daily_question2_im",
        parameters: {"order": state.questionId.value});

    state.subscription =
        App.eventBus.on<DayQaRefreshAnswerEvent>().listen((event) {
      onRefresh();
      state.scrollController.jumpTo(0);
    });

    state.inputFocusNode.addListener(() {
      if (!state.inputFocusNode.hasFocus) {
        // 失去焦点时关闭键盘
        FocusManager.instance.primaryFocus?.unfocus();
      }
    });

    _doHttpQuestionList(isFirst: true);
  }

  @override
  void onClose() {
    super.onClose();
    state.subscription.cancel();
    state.inputController.dispose();
    state.inputFocusNode.dispose();
    state.scrollController.dispose();
    state.easyRefreshController.dispose();
  }

  /// 获取问题回答列表
  /// isFirst：是否首次进入
  _doHttpQuestionList({bool isFirst = false}) {
    Api.post((client) {
      return client.getQuestionItems(int.parse(state.questionId.value),
          state.page.value, state.size.value);
    }, isShowDialog: isFirst)
        .then((result) async {
      if (state.page.value == 1) {
        state.answerBean.value = result;
        state.answers.value = result?.items ?? [];
      } else {
        if (result!.items!.isNotEmpty) {
          state.answers.value.addAll(result.items!);
          state.easyRefreshController.finishLoad();
        } else {
          state.easyRefreshController.finishLoad(IndicatorResult.success);
        }
      }
      isMyAnswer();
      isOtherAnswer();
      state.answers.refresh();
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
    await _doHttpQuestionList();
    state.easyRefreshController.finishRefresh(IndicatorResult.success);
    state.easyRefreshController.resetFooter();
  }

  /// 上拉加载
  onLoad() async {
    state.page.value = state.page.value += 1;
    await _doHttpQuestionList();
  }

  /// 回答问题
  doHttpAnswerQuestion() {
    if (state.inputController.text.isEmpty) {
      if (state.answers.value.isEmpty) {
        MyToastUtil.showFormalToast('请输入你的想法哦~');
      } else {
        MyToastUtil.showFormalToast('请输入你的补充哦~');
      }
      return;
    }

    ssReportSSEEvent("daily_question_over", parameters: {
      "order": state.questionId.value,
      "number_suc": "第${state.dayStr.value.substring(3, 4)}题"
    });

    Api.post((client) {
      return client.answerQuestion(
          int.parse(state.questionId.value), state.inputController.text);
    }).then((result) async {
      state.isInputNull.value = true;
      final date = Jiffy.now().format(pattern: "yyyy-MM-dd HH:mm:ss");
      var answer =
          Answer(state.inputController.text, userCenter.user?.code, date);
      state.answers.value.insert(0, answer);
      state.answers.refresh();
      state.scrollController.jumpTo(0);
      state.inputController.text = "";
      FocusScope.of(Get.context!).unfocus();
      isMyAnswer();
      isOtherAnswer();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_DAT_ANSWER);
      noticeOtherAnswerAll();
      finishTask("question");
      if (state.answers.length == 2 &&
          state.isOtherAnswer.value == true &&
          state.isMyAnswer.value == true) {
        ssUserAdd({"user_answer": 1});
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 滑动到最底部
  void _scrollToBottom() {
    if (state.scrollController.hasClients) {
      state.scrollController.animateTo(
        state.scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
  }

  /// 自己有没有回答
  void isMyAnswer() {
    for (var item in state.answers.value) {
      if (item.userCode == userCenter.user?.code) {
        state.isMyAnswer.value = true;
        break;
      }
    }
  }

  /// 对方有没有回答
  void isOtherAnswer() {
    for (var item in state.answers.value) {
      if (item.userCode != userCenter.user?.code) {
        state.isOtherAnswer.value = true;
        break;
      }
    }
  }

  /// 都回答了，通知对方刷新
  void noticeOtherAnswerAll() {
    if (state.isMyAnswer.value && state.isOtherAnswer.value) {
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_FRESH_DAT_ANSWER_ALL);
    }
  }
}
