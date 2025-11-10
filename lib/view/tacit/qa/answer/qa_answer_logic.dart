import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../../../../app.dart';
import '../../../../bean/tacit_questions_bean.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../dialog/public_dialog.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import 'qa_answer_state.dart';

class QaAnswerLogic extends GetxController {
  final QaAnswerState state = QaAnswerState();

  late Timer _timer;
  int _countdownTime = 0;

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("understand_im", parameters: {"page_name": "答题页"});

    state.answerBean.value = Get.arguments as TacitQuestionsItem;
    state.questionsList.value = state.answerBean.value!.questions!;

    _countdownTime = 5;
    startCountdownTimer();
  }

  @override
  void onClose() {
    super.onClose();
    _timer.cancel();
    for (var item in state.questionsList.value) {
      item.responseIndex = 999;
    }
    state.questionsList.refresh();
  }

  /// 启动倒计时（画笔动画）
  void startCountdownTimer() {
    const oneSec = const Duration(milliseconds: 460);

    _timer = Timer.periodic(
        oneSec,
        (timer) => {
              if (_countdownTime < 1)
                {_timer.cancel()}
              else
                {
                  _countdownTime = _countdownTime - 1,
                  if (_countdownTime == 4)
                    {
                      state.penMoveStepToShow1.value = true,
                      state.penMoveStepToShowOpacity1.value =
                          state.penMoveStepToShowOpacity1.value == 0 ? 1.0 : 0.0
                    },
                  if (_countdownTime == 3)
                    {
                      Future.delayed(const Duration(milliseconds: 600), () {
                        state.penMoveStepToShow2.value = true;
                        state.penMoveStepToShowOpacity2.value =
                            state.penMoveStepToShowOpacity2.value == 0
                                ? 1.0
                                : 0.0;
                      })
                    },
                  if (_countdownTime == 2)
                    {
                      Future.delayed(const Duration(milliseconds: 600), () {
                        state.penMoveStepToShow3.value = true;
                        state.penMoveStepToShowOpacity3.value =
                            state.penMoveStepToShowOpacity3.value == 0
                                ? 1.0
                                : 0.0;
                      })
                    },
                  if (_countdownTime == 1)
                    {
                      Future.delayed(const Duration(milliseconds: 600), () {
                        state.penMoveStepToShow4.value = true;
                        state.penMoveStepToShowOpacity4.value =
                            state.penMoveStepToShowOpacity4.value == 0
                                ? 1.0
                                : 0.0;
                      })
                    },
                  if (_countdownTime == 0)
                    {
                      Future.delayed(const Duration(milliseconds: 600), () {
                        state.penMoveStepToShow5.value = true;
                      })
                    },
                }
            });
  }

  /// 选择答案
  selectAnswer(int pageIndex, int responseIndex) {
    state.questionsList.value[pageIndex].responseIndex = responseIndex;
    state.questionsList.refresh();

    // 自动跳转下一页
    if (state.subjectIndex.value + 1 < state.questionsList.value.length) {
      state.pageController.nextPage(
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
    }
  }

  /// 是否所有问题都选择答案
  bool isAllAnswer() {
    var isAll = true;
    for (var item in state.questionsList.value) {
      if (item.responseIndex == 999) {
        isAll = false;
      }
    }
    return isAll;
  }

  /// 提交答案
  doHttpAnswerTacitQuestion() {
    List<int> responseIndexList = [];
    for (var item in state.questionsList.value) {
      responseIndexList.add(item.responseIndex!);
    }
    Api.post((client) {
      return client.answerTacitQuestion(
          state.answerBean.value!.id!, responseIndexList);
    }).then((result) async {

      String joinedIds = state.questionsList.value
          .map<String>((item) => item.id.toString())
          .join(';');

      ssReportSSEEvent("understand_answer_suc", parameters: {
        "group_order": state.answerBean.value?.groupId,
        "order": joinedIds
      });

      MessageManager.syncStatusMessage(MessageManager.MESSAGE_COMPLETE_QA);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      App.eventBus.fire(QuestionPageRefreshEvent());
      App.eventBus.fire(RefreshTacitEvent());
      Future.delayed(const Duration(milliseconds: 1000), () {
        Get.offNamed(Routes.qaComplete, parameters: {
          "id": "${state.answerBean.value!.id!}",
          "isAnswer": "true"
        });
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
