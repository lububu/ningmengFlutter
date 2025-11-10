import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/view/main/main/logic.dart';

import '../../../bean/sign_contract_result.dart';
import 'state.dart';

class TestLogic extends GetxController {
  final TestState state = TestState();
  TextEditingController controller = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  addYoke() {
    Api.post((client) => client.testAddYoke()).then((v) {}).catchError((e) {});
  }

  ///添加足迹
  addFoot() {
    final text = controller.text;
    if (text.isNotEmpty != true) {
      MyToastUtil.showFormalToast("请输入足迹id");
      return;
    }
    try {
      final id = int.parse(text);
      Api.post((client) => client.getFootstepById(id)).then((v) {
        if (v != null) {
          MyToastUtil.showFormalToast("添加成功");
          Get.find<MainPageLogic>()
              .popHandler
              .addAward(Awards("footstep", footstep: v, priority: 10));
        }else{

          MyToastUtil.showFormalToast("没有获取到足迹");
        }
      }).catchError((e) {});
    } catch (e) {
      print(e);
      MyToastUtil.showFormalToast("请输入正确的足迹id${e.toString()}");
      return;
    }
  }
}
