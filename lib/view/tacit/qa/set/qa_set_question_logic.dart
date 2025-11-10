import 'dart:async';
import 'dart:convert';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../bean/group_tacit_questions_bean.dart';
import '../../../../bean/questions_bean.dart';
import '../../../../bean/tacit_questions_single_bean.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/utils/my_sp_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/task_utils.dart';
import 'qa_set_question_state.dart';

class QaSetQuestionLogic extends GetxController {
  final QaSetQuestionState state = QaSetQuestionState();

  final UserManager userCenter = Get.find<UserManager>();

  late Timer _timer;
  int _countdownTime = 0;
  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("understand_im", parameters: {"page_name": "出题页"});

    doHttpGetGroupTacitQuestions();

    _countdownTime = 5;
    startCountdownTimer();
  }

  @override
  void onClose() {
    super.onClose();
    _timer.cancel();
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

  /// 获取今日问答套题
  doHttpGetGroupTacitQuestions() {
    final mGroupId = MySPUtil.get("groupId");
    final mQuestionsList = MySPUtil.get("questionsList");

    if (null == mGroupId || null == mQuestionsList) {
      Api.post((client) {
        return client.listGroupTacitQuestions();
      }).then((result) async {
        state.groupId.value = result?.id ?? 0;
        state.questionsList.value = result?.questions ?? [];

        MySPUtil.set("groupId", state.groupId.value);
        String questionsListList = json.encode(state.questionsList.value);
        MySPUtil.set("questionsList", questionsListList);
        MySPUtil.set("originalQuestionsList", questionsListList);
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    } else {
      state.groupId.value = mGroupId;
      final questionsList = jsonDecode(mQuestionsList) as List;
      state.questionsList.value = questionsList
          .map((item) => Questions.fromJson(item as Map<String, dynamic>))
          .toList();
    }
  }

  /// 确认出题
  doHttpConfirmTacitQuestions() {
    String joinedIds = state.questionsList.value
        .map<String>((item) => item.id.toString())
        .join(';');

    final originalQuestionsList = MySPUtil.get("originalQuestionsList");
    String joinedOriginIds = "";

    if (originalQuestionsList != null) {
      List<dynamic> originalJsonList = jsonDecode(originalQuestionsList);
      List<Questions> originalList = originalJsonList
          .map((item) => Questions.fromJson(item as Map<String, dynamic>))
          .toList();

      List<String> replacedIds = [];
      for (int i = 0; i < state.questionsList.value.length; i++) {
        if (i < originalList.length) {
          String currentId = state.questionsList.value[i].id.toString();
          String originalId = originalList[i].id.toString();
          if (currentId != originalId) {
            replacedIds.add(originalId);
          }
        }
      }
      joinedOriginIds = replacedIds.join(';');
    }

    List<QuestionsBean> questionsList = [];
    for (var item in state.questionsList.value) {
      final qb =
          QuestionsBean(item.id, item.question, item.options, item.answerIndex);
      questionsList.add(qb);
    }
    Api.post((client) {
      return client.confirmTacitQuestions(state.groupId.value, questionsList);
    }).then((result) async {
      print(
          "套题id${state.groupId.value}--单题id${joinedIds}--被换题原始id${joinedOriginIds}");
      ssReportSSEEvent("understand_suc",
          parameters: {"group_order": state.groupId.value, "order": joinedIds});
      ssReportSSEEvent("understand_change_ck", parameters: {
        "group_order": state.groupId.value,
        "order": joinedIds,
        "change_order": joinedOriginIds
      });

      MyToastUtil.showFormalToast('出题成功辣');
      MySPUtil.remove("groupId");
      MySPUtil.remove("questionsList");
      MySPUtil.remove("originalQuestionsList");
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_SET_QA);
      App.eventBus.fire(QuestionPageRefreshEvent());
      App.eventBus.fire(RefreshTacitEvent());
      finishTask("tacit_question");
      Get.back(result: 'refresh');
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 设置答案
  setAnswer(int pageIndex, int answerIndex) {
    state.questionsList[pageIndex].answerIndex = answerIndex;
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
    for (var item in state.questionsList) {
      if (item.answerIndex == 999) {
        isAll = false;
      }
    }
    return isAll;
  }

  /// 获取单题
  doHttpGetRandomTacitQuestion() {
    Api.post((client) {
      return client.randomTacitQuestion();
    }).then((result) async {
      state.questionsList[state.subjectIndex.value].id = result?.question?.id;
      state.questionsList[state.subjectIndex.value].answerIndex = 999;
      state.questionsList[state.subjectIndex.value].question =
          result?.question?.question;
      state.questionsList[state.subjectIndex.value].options =
          result?.question?.options;
      state.questionsList.refresh();

      var questionsListStr = MySPUtil.get("questionsList");
      List<Questions> questionsList = (json.decode(questionsListStr) as List)
          .map((item) => Questions.fromJson(item))
          .toList();
      questionsList[state.subjectIndex.value].id = result?.question?.id;
      questionsList[state.subjectIndex.value].answerIndex = null;
      questionsList[state.subjectIndex.value].question =
          result?.question?.question;
      questionsList[state.subjectIndex.value].options =
          result?.question?.options;

      String questionsListList = json.encode(questionsList);
      MySPUtil.set("questionsList", questionsListList);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~${e.msg}');
      }
    });
  }

  /// 更新编辑的题
  void upEditQuestion(Question question) {
    state.questionsList[state.subjectIndex.value].id = question.id;
    state.questionsList[state.subjectIndex.value].answerIndex = 999;
    state.questionsList[state.subjectIndex.value].question = question.question;
    state.questionsList[state.subjectIndex.value].options = question.options;
    state.questionsList.refresh();

    var questionsListStr = MySPUtil.get("questionsList");
    List<Questions> questionsList = (json.decode(questionsListStr) as List)
        .map((item) => Questions.fromJson(item))
        .toList();
    questionsList[state.subjectIndex.value].id = question.id;
    questionsList[state.subjectIndex.value].answerIndex = null;
    questionsList[state.subjectIndex.value].question = question.question;
    questionsList[state.subjectIndex.value].options = question.options;

    String questionsListList = json.encode(questionsList);
    MySPUtil.set("questionsList", questionsListList);
  }
}
