import 'package:get/get.dart';
import 'package:flutter/widgets.dart';

import '../../../../bean/sign_contract_result.dart';
import '../../../../dialog/gain_rewards_dialog.dart';
import '../../../../message/message_manager.dart';
import '../../../../user/user_center.dart';
import 'mail_detais_gift_state.dart';

class MailDetaisGiftLogic extends GetxController {
  final MailDetaisGiftState state = MailDetaisGiftState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    if(Get.arguments != null){
      state.bean.value = Get.arguments['bean'];
      state.awards.value = Get.arguments['awards'] ?? [];
      state.index.value = Get.arguments['index'];
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if(state.bean.value?.hasTaken == false){
        _showRewardsSequentially(state.awards, 0, state.index.value);
      }else{
        state.isShowGet.value = true;
      }
    });
  }

  /// 显示奖励弹窗
  void _showRewardsSequentially(List<Awards> rewards, int currentIndex, int index) {
    // 所有奖励显示完毕，更新UI
    if (currentIndex >= rewards.length) {
      state.isShowGet.value = true;

      userCenter.loadFishCount();
      userCenter.modifyProperty();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);

      userCenter.loadMyFurniture();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FURNITURE);

      userCenter.loadRedPointData();
      return;
    }
    showGainRewardsDialog(rewards[currentIndex], endAction: (msg) {
      _showRewardsSequentially(rewards, currentIndex + 1, index);
    });
  }
}