import 'dart:io';

import 'package:get/get.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/Analytics.dart';

import '../../../app.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import '../answer/day_qa_answer_view.dart';
import 'day_qa_main_not_state.dart';

class DayQaMainNotLogic extends GetxController {
  final DayQaMainNotState state = DayQaMainNotState();

  UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("daily_question1_im", parameters: {"state":"可领取"});

    state.source.value = (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";

    state.subscription =
        App.eventBus.on<DayQaGetRefreshFirstEvent>().listen((event) {
      doHttpToDayQuestionsList();
    });

    doHttpReadQuestion();
  }

  @override
  void onClose() {
    super.onClose();
    state.subscription.cancel();
  }

  /// 已读消息
  doHttpReadQuestion() {
    if (globalStoreData.redPoint.hasNewQuestion.value) {
      Api.post((client) {
        return client.readQuestion();
      }).then((result) async {
        Get.find<UserManager>().loadRedPointData();
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }
  }

  /// 领取今日问答
  doHttpGetQuestion() {
    Api.post((client) {
      return client.getQuestion();
    }).then((result) async {
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_FRESH_DAT_FIRST_RECEIVE);
      doHttpToDayQuestionsList();
    }).catchError((e) {
      if (e is RequestFailException) {
        if (e.msg != "还不能领取新的问答") {
          MyToastUtil.showFormalToast(e.msg);
        }
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取今日问答列表
  doHttpToDayQuestionsList() {
    Api.post((client) {
      return client.getListQuestions(1, 1);
    }).then((result) async {
      var id = result?.questions?[0].question?.id.toString() ?? "";
      if (Platform.isIOS) {
        Get.back();
        Get.to(() => DayQaAnswerPage(),
            transition: Transition.rightToLeft,
            popGesture: false, // 直接禁用
            duration: const Duration(milliseconds: 250),
            arguments: {
              "dayStr": "day1",
              "questionId": id,
              "isFromDayQaMainNotPage": "not"
            });
        return;
      }
      Get.offNamed(Routes.dayQaAnswer, arguments: {
        "dayStr": "day1",
        "questionId": id,
        "isFromDayQaMainNotPage": "not",
        "source": state.source.value
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
