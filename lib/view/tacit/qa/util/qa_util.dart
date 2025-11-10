import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/utils/my_toast_util.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';

/// 默契问答工具类
class QaUtil{

  // 跳转默契问答
  // 根据数据有无判断跳转哪个页面
  static doHttpToTacitQuestionsList() {
    Api.post((client) {
      return client.listMikaTacitQuestions(1, 10);
    }).then((result) async {
      final questionsList = result?.items ?? [];
      if (questionsList.isNotEmpty) {
        Get.toNamed(Routes.qaMain);
      } else {
        Get.toNamed(Routes.qaSetQuestion);
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}