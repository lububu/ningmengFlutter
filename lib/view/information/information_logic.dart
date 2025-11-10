import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/date_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';

import '../../route/Routes.dart';
import '../../utils/Analytics.dart';
import 'information_state.dart';

class InformationLogic extends GetxController {
  final InformationState state = InformationState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("data_im");
    state.statusBarHeight.value = MediaQuery
        .of(Get.context!)
        .padding
        .top;

    state.name.value = userCenter.user?.name ?? '';
    state.sex.value = userCenter.user?.gender ?? '';

    String mBirthday = userCenter.user?.birthday ?? '';
    late DateTime mDateTime;
    if (mBirthday != '') {
      mDateTime = DateTime.parse(
          "${mBirthday.substring(0, 4)}-${mBirthday.substring(5, 7)}-${mBirthday
              .substring(8, 10)}");
      // state.birthday.value = "${DateUtil.getAgeByBri(mDateTime)}岁";
      state.birthday.value = mBirthday.substring(0, 10);
    }

    state.constellation.value = userCenter.user?.constellation ?? '';
  }

  @override
  void onClose() {
    state.birthdayAnimationController.removeListener();
    state.constellationAnimationController.removeListener();
    super.onClose();
  }

  /// 设置星座
  void setConstellation() {
    state.constellation.value = DateUtil.setConstellation(state.birthday.value);
  }

  /// 修改信息
  void saveInformation() {
    Api.post((client) {
      return client.modifyUserInfo(state.name.value, state.sex.value, '',
          state.birthday.value, state.constellation.value);
    }).then((v) {
      final um = Get.find<UserManager>();
      um.updateUserinfo().then((_){
        um.reportUserInfo();
      });
      Get.offNamed(Routes.home);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
