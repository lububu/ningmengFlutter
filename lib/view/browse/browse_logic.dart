import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';

import '../../app.dart';
import '../../core/utils/my_sp_util.dart';
import '../../route/Routes.dart';
import '../../user/user_center.dart';
import 'browse_state.dart';

class BrowseLogic extends GetxController {
  final BrowseState state = BrowseState();

  final userCenter = Get.find<UserManager>();
  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
  }

  agreePrivacy() async {
    MySPUtil.set("is_agree_privacy", true);
    await App.initApp();
    Get.back();
    Get.offNamed(Routes.login);
  }
}
