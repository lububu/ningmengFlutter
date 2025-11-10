import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/date_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';

import '../../dialog/head_modify_dialog.dart';
import '../../route/Routes.dart';
import 'information_modify_state.dart';

class InformationModifyLogic extends GetxController {
  final InformationModifyState state = InformationModifyState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.name.value = userCenter.user?.name ?? '';
    state.sex.value = userCenter.user?.gender ?? '';

    String mBirthday = userCenter.user?.birthday ?? '';
    late DateTime mDateTime;
    if (mBirthday.length >= 10) {
      mDateTime = DateTime.parse(
          "${mBirthday.substring(0, 4)}-${mBirthday.substring(5, 7)}-${mBirthday.substring(8, 10)}");
      // state.birthday.value = "${DateUtil.getAgeByBri(mDateTime)}岁";
      state.birthday.value = mBirthday.substring(0, 10);
    }

    state.constellation.value = userCenter.user?.constellation ?? '';

    String mReceiveDate = userCenter.user?.mika?.start_time ?? '';
    late DateTime mReceiveTime;
    if (mReceiveDate.length >= 10) {
      mReceiveTime = DateTime.parse(
          "${mReceiveDate.substring(0, 4)}-${mReceiveDate.substring(5, 7)}-${mReceiveDate.substring(8, 10)}");
      // state.birthday.value = "${DateUtil.getAgeByBri(mDateTime)}岁";
      state.receiveDate.value = mReceiveDate.substring(0, 10);
    }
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
    // var dateStr = "2010-01-01";
    // var constellationStr = DateUtil.setConstellation(dateStr);

    //判断一下 加入默认值
    // if (state.birthday.isEmpty) {
    //   state.birthday.value = "2010-01-01";
    //   setConstellation();
    // }

    Api.post((client) {
      return client.modifyMikaInfo(
          state.name.value,
          state.sex.value,
          userCenter.user?.head ?? '',
          state.birthday.value,
          state.constellation.value,
          state.receiveDate.value);
    }).then((v) {
      // if(v?.status == 1){
      final um = Get.find<UserManager>();
      um.updateUserinfo().then((_) {
        um.reportUserInfo();
      });
      MyToastUtil.showFormalToast("修改成功");
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_USER_INFO_CHANGE);
      Get.back();
      // }
      // if(v?.status == 2){
      //   MyToastUtil.showFormalToast('包含敏感内容${v?.keywords}，请修改一下吧');
      // }
      // if(v?.status == 3){
      //   MyToastUtil.showFormalToast('图片违规，请修改一下吧');
      // }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void showHeadModify(){
    showHeadModifyDialog((){
      MyToastUtil.showFormalToast('保存成功辣');
      Get.back();
    });
  }
}
