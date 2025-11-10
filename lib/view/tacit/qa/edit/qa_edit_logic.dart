import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../bean/group_tacit_questions_bean.dart';
import '../../../../bean/tacit_questions_single_bean.dart';
import 'qa_edit_state.dart';

class QaEditLogic extends GetxController {
  final QaEditState state = QaEditState();

  @override
  void onInit() {
    super.onInit();
    state.subjectIndex.value = int.tryParse(Get.parameters['subjectIndex'] ?? "-1") ?? -1;

    final question = Get.arguments as Questions?;
    state.question.value = question;
    state.questionId.value = question?.id ?? 0;
    state.questionText.value = question?.question ?? '';

    final options = question?.options ?? [];
    state.answerOneText.value = options.isNotEmpty ? options[0] : '必填';
    state.answerTwoText.value = options.length > 1 ? options[1] : '必填';
    state.answerThreeText.value = options.length > 2 ? options[2] : '非必填';
    state.answerFourText.value = options.length > 3 ? options[3] : '非必填';
  }

  @override
  void onClose() {
    super.onClose();
    state.inputController.dispose();
    state.inputFocusNode.dispose();
  }

  /// 清空
  void onClear() {
    state.questionText.value = '输入你的问题吧~';
    state.answerOneText.value = '必填';
    state.answerTwoText.value = '必填';
    state.answerThreeText.value = '非必填';
    state.answerFourText.value = '非必填';
    state.saveBtnState.value = false;
    state.clearBtnState.value = false;
    MyToastUtil.showFormalToast('清空啦');
  }

  /// 获取清空按钮状态
  void getClearState() {
    if (state.questionText.value != '输入你的问题吧~' &&
        state.answerOneText.value != '必填' &&
        state.answerTwoText.value != '必填' &&
        state.answerThreeText.value != '非必填' &&
        state.answerFourText.value != '非必填') {
      state.clearBtnState.value = true;
    } else {
      state.clearBtnState.value = false;
    }
  }

  /// 保存
  void save() {
    if (state.questionText.value == '输入你的问题吧~' &&
        state.answerOneText.value == '必填' &&
        state.answerTwoText.value == '必填' &&
        state.answerThreeText.value == '非必填' &&
        state.answerFourText.value == '非必填') {
      MyToastUtil.showFormalToast('请输入你的问题哦');
    } else if (state.questionText.value != '输入你的问题吧~' &&
        (state.answerOneText.value == '必填' ||
            state.answerTwoText.value == '必填')) {
      MyToastUtil.showFormalToast('请输入选项哦');
    } else if (state.answerOneText.value != '必填' &&
        state.answerTwoText.value != '必填' &&
        state.questionText.value == '输入你的问题吧~') {
      MyToastUtil.showFormalToast('请输入你的问题哦');
    } else if (state.answerOneText.value != '必填' &&
        state.answerTwoText.value != '必填' &&
        state.questionText.value != '输入你的问题吧~') {
      var options = <String>[];
      if (state.answerOneText.value != '必填') {
        options.add(state.answerOneText.value);
      }
      if (state.answerTwoText.value != '必填') {
        options.add(state.answerTwoText.value);
      }
      if (state.answerThreeText.value != '非必填') {
        options.add(state.answerThreeText.value);
      }
      if (state.answerFourText.value != '非必填') {
        options.add(state.answerFourText.value);
      }

      Question question = Question(state.questionId.value, state.questionText.value, options);
      Get.back(result: {"returnEditQuestion": question});
    }
  }

  /// 修改
  void up(int inputType) {
    switch (inputType) {
      case 0:
        state.questionText.value = state.inputController.text;
        break;
      case 1:
        state.answerOneText.value = state.inputController.text;
        break;
      case 2:
        state.answerTwoText.value = state.inputController.text;
        break;
      case 3:
        state.answerThreeText.value = state.inputController.text;
        break;
      case 4:
        state.answerFourText.value = state.inputController.text;
        break;
    }
    if (state.questionText.value == '输入你的问题吧~' &&
        state.answerOneText.value == '必填' &&
        state.answerTwoText.value == '必填' &&
        state.answerThreeText.value == '非必填' &&
        state.answerFourText.value == '非必填') {
      state.saveBtnState.value = false;
    } else if (state.questionText.value != '输入你的问题吧~' &&
        (state.answerOneText.value == '必填' ||
            state.answerTwoText.value == '必填')) {
      state.saveBtnState.value = false;
    } else if (state.answerOneText.value != '必填' &&
        state.answerTwoText.value != '必填' &&
        state.questionText.value == '输入你的问题吧~') {
      state.saveBtnState.value = false;
    } else if (state.answerOneText.value != '必填' &&
        state.answerTwoText.value != '必填' &&
        state.questionText.value != '输入你的问题吧~') {
      state.saveBtnState.value = true;
    }
    state.clearBtnState.value = true;
    Get.back();
  }
}
