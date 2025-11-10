import 'package:get/get.dart';

import '../../../../../bean/picture_question_bean.dart';
import '../../../../../core/utils/my_toast_util.dart';
import '../../../../../net/api.dart';
import '../../../../../route/Routes.dart';
import '../../../../../utils/Analytics.dart';
import 'what_the_doodle_set_state.dart';

class WhatTheDoodleSetLogic extends GetxController {
  final WhatTheDoodleSetState state = WhatTheDoodleSetState();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("tacit_draw_im",parameters: {"page_name":"出题页(选择题)"});

    state.num.value = int.tryParse(Get.parameters['num'] ?? "1") ?? 1;

    doHttpGetRandomTacitPicture(false);
  }

  /// 切换是否同意Mika制作组征集使用
  void changeAgree() {
    state.isAgree.value = !state.isAgree.value;
  }

  /// 获取你画我猜问题列表
  /// isRefresh：是否刷新题目
  doHttpGetRandomTacitPicture(bool isRefresh) {
    Api.post((client) {
      return client.randomTacitPicture(8);
    }).then((result) async {
      if (result!.items != null || result.items!.isNotEmpty) {
        state.pictureQuestionItems.value = result.items!;

        if(isRefresh){
          result.items?.forEach((item) => item.isSelect = false);
          state.selectedCount.value = 0;
        }
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print(e.toString());
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 编辑题目返回赋值
  void editQuestionRefresh(PictureQuestionItems question) {
    state.pictureQuestionItems.value = state.pictureQuestionItems
        .map((e) => e.id == question.id ? question : e)
        .toList();
    state.selectedCount.value = state.pictureQuestionItems.where((e) => e.isSelect!).length;
  }

  /// 选中和取消选中题目
  void selectQuestion(PictureQuestionItems question) {
    if(!question.isSelect! && state.selectedCount.value >= state.num.value){
      MyToastUtil.showFormalToast('已经选够${state.num.value}道题啦');
      return;
    }
    question.isSelect = !question.isSelect!;
    state.selectedCount.value = state.pictureQuestionItems.where((e) => e.isSelect!).length;
    state.pictureQuestionItems.value = [...state.pictureQuestionItems];
  }

  /// 出题
  void doHttpSetQuestion() {
    if (state.selectedCount.value < state.num.value) {
      MyToastUtil.showFormalToast('请选够${state.num.value}道题目哦');
      return;
    }

    final selectedQuestions = state.pictureQuestionItems.where((item) => item.isSelect == true).toList();
    Get.toNamed(Routes.whatTheDoodlePaintingPage, parameters: {'isAgree': state.isAgree.value.toString()},arguments: {'pictureQuestions': selectedQuestions});
  }
}
