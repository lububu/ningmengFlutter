import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

///个人中心模块基类控制器
class MineBaseGetxContrller extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    if (kDebugMode) {
      print('onInt 进入====> className == $runtimeType');
    }
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    if (kDebugMode) {
      print('onClose 释放====> className == $runtimeType');
    }
  }

  void onBackClick() {
    Get.back();
  }
}
