import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../bean/questions_public_bean.dart';
import '../../../../bean/tacit_questions_bean.dart';

class QaAnswerState {
  QaAnswerState() {
    ///Initialize variables
  }

  var pageController = PageController(viewportFraction: 0.9);

  // 画笔移动的次数对应的显示标识
  var penMoveStepToShow1 = false.obs;
  var penMoveStepToShow2 = false.obs;
  var penMoveStepToShow3 = false.obs;
  var penMoveStepToShow4 = false.obs;
  var penMoveStepToShow5 = false.obs;

  // 画笔移动的次数对应的隐藏值
  var penMoveStepToShowOpacity1 = 1.0.obs;
  var penMoveStepToShowOpacity2 = 1.0.obs;
  var penMoveStepToShowOpacity3 = 1.0.obs;
  var penMoveStepToShowOpacity4 = 1.0.obs;
  var penMoveStepToShowOpacity5 = 1.0.obs;

  // 题目
  var answerBean = Rx<TacitQuestionsItem?>(null);

  // 问题列表
  var questionsList = <QuestionsPublicBean>[].obs;

  // 答案
  var answerList = <QuestionsPublicBean>[].obs;

  // 当前题下标（用于顶部1/5）
  var subjectIndex = 0.obs;

}
