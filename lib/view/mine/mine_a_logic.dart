import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/bean/day_task_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/home_matched_bottom.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bean/sign_contract_result.dart';
import '../../dialog/exchange_dialog.dart';
import '../../dialog/gain_rewards_dialog.dart';
import '../../main.dart';
import 'mine_a_state.dart';

class MineLogic extends MineBaseGetxContrller {
  final MineState state = MineState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    // UserManager.globalConfig?
    if (Platform.isIOS) {
      state.qqCode.value = globalStoreData.globalConfig.value?.iosqqGroupNumber ?? "";
    } else {
      state.qqCode.value = globalStoreData.globalConfig.value?.qqGroupNumber ?? "";
    }
  }

  // 加入QQ群
  void joinQQGroup() async {
    const String key = "zh9b7kjLpUaVWtLS3PD9zGXGIKlGtFk0"; // 替换你的QQ群key
    String groupNumber = state.qqCode.value; // 替换你的QQ群号
    String urlStr =
        "mqqapi://card/show_pslcard?src_type=internal&version=1&uin=$groupNumber&key=$key&card_type=group&source=external&jump_from=webapi";

    if (await canLaunchUrl(Uri.parse(urlStr))) {
      await launchUrl(Uri.parse(urlStr));
    } else {
      debugPrint("无法跳转到QQ");
      MyToastUtil.showFormalToast('未安装QQ');
    }
  }

  // 显示领取奖励弹窗
  void showRewardDialog(Awards awards, int length) {
    showGainRewardsDialog(awards, endAction: (msg) {
      state.showGainRewardsDialogNumber.value += 1;
      if (state.showGainRewardsDialogNumber.value != length) {
        showRewardDialog(
            state.awardsList.value[state.showGainRewardsDialogNumber.value],
            state.awardsList.value.length);
      }
    });
  }

  // 兑换码
  void exchange() {
    if (userCenter.user?.lestBoy() == true) {
      showExchangeDialog(Get.context!, (value) {
        state.awardsList.value = value;
        if (state.awardsList.value.isNotEmpty) {
          showRewardDialog(
              state.awardsList.value[state.showGainRewardsDialogNumber.value],
              state.awardsList.value.length);
        }
      });
    } else {
      MyToastUtil.showFormalToast('请先孵化Mika哦');
    }
  }
}
