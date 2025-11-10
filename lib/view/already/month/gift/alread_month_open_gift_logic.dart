import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app.dart';
import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/sign_contract_result.dart';
import '../../../../core/utils/my_sp_util.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../main.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/report_utils.dart';
import '../../../main/main/logic.dart';
import 'alread_month_open_gift_state.dart';

class AlreadMonthOpenGiftLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadMonthOpenGiftState state = AlreadMonthOpenGiftState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    initLookForAnimation();
  }

  @override
  void onReady() {
    super.onReady();
    startLookForAnimation();
  }

  @override
  void onClose() {
    print('满月关闭页面---拆礼物');
    state.lookForAnimationController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------拆礼物动画相关
  /// 初始化拆礼物Lottie动画
  void initLookForAnimation() {
    state.lookForAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );
  }

  /// 启动拆礼物动画
  void startLookForAnimation() {
    state.lookForAnimationController.forward();
  }

  /// 返回
  /// isComplete：是否是完成节日流程返回，true是，false否
  void back(bool isComplete) {
    fireGlobalEvent(FullMonthCompleteEvent(isComplete));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 拆开礼物
  void openGift() {
    Api.post((client) {
      return client.festivalFinish(state.mikaFestivalItem.value!.id!);
    }).then((result) async {
      Get.find<UserManager>().calculateUnRedStoryAndFootstepNum("footstep");
      final awards = result?.awards;
      if (awards?.isNotEmpty == true) {
        Get.find<MainPageLogic>().popHandler.addAwards(awards!);
        final fishAwards = awards.firstWhereOrNull((item) => item.type == "fish");
        reportAwardFish("情感化小游戏奖励", fishAwards);
        reportAwardFurniture("情感化小游戏奖励", awards);
      }
      completeFestival();
      back(true);
    });
  }

  /// 完成节日
  void completeFestival() {
    final myFestivals = MySPUtil.get("myFestivals");
    final Map<String, dynamic> data = jsonDecode(myFestivals);
    final MikaFestivalsBean bean = MikaFestivalsBean.fromJson(data);

    for (var i = 0; i < bean.items!.length; i++) {
      if (bean.items![i].type == 'month') {
        bean.items!.removeAt(i);
      }
    }

    if(bean.items!.isNotEmpty){
      MySPUtil.set("myFestivals", json.encode(bean));
      globalStoreData.festival.value = json.encode(bean);
    }else{
      MySPUtil.remove("myFestivals");
      globalStoreData.festival.value = '';
    }
    fireGlobalEvent(HomeFestivalRefreshEvent());
  }
}
