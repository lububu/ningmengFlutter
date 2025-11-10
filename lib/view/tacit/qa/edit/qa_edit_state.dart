import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../../../bean/group_tacit_questions_bean.dart';


class QaEditState {
  QaEditState() {
    ///Initialize variables
  }

  final TextEditingController inputController = TextEditingController();
  final FocusNode inputFocusNode = FocusNode();

  /// 问题实体类
  var question = Rx<Questions?>(null);

  /// 编辑问题的下标
  var subjectIndex = 0.obs;

  /// 问题Id
  var questionId = 0.obs;

  /// 问题
  var questionText = '输入你的问题吧~'.obs;

  /// 答案
  var answerOneText = ''.obs;
  var answerTwoText = ''.obs;
  var answerThreeText = ''.obs;
  var answerFourText = ''.obs;

  /// 输入内容长度
  var inputTextLength = 0.obs;

  /// 保存按钮状态
  var saveBtnState = true.obs;

  /// 清空按钮状态
  var clearBtnState = true.obs;
}
