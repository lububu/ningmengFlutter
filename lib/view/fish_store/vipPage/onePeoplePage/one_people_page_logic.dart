import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../../../../app.dart';
import '../../../../bean/sign_contract_result.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../dialog/gain_rewards_dialog.dart';
import '../../../../dialog/public_dialog.dart';
import '../../../../dialog/vip_buy_bottom.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../main.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../pay/pay_utils.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import '../../logic.dart';
import '../vip_page_logic.dart';
import 'one_people_page_state.dart';

class OnePeoplePageLogic extends GetxController with SingleGetTickerProviderMixin{
  final OnePeoplePageState state = OnePeoplePageState();
  final UserManager userManager = Get.find<UserManager>();
  final fishStoreLogic = Get.find<FishStoreLogic>();
  Timer? _autoPlayTimer;

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("shop_im",parameters: {"page_name":"单人月卡商店","refer_entrance": fishStoreLogic.state.frontEntranceName.value});

    state.mPayUtil = PayUtils();

    state.onePersonsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 5000),
      vsync: this,
    )..repeat();

    doHttpListVipGoods();
  }

  @override
  void onClose() {
    super.onClose();
    _autoPlayTimer?.cancel();
    state.onePersonsAnimationController.dispose();
    if(state.mPayUtil != null){
      state.mPayUtil.dispose();
    }
  }

  /// 获取月卡数据
  doHttpListVipGoods() {
    Api.post((client) {
      return client.listVipGoods();
    }).then((result) async {
      if(result != null && result.items!.isNotEmpty){
        for (var item in result.items!) {
          if(item.type == 'single_month'){
            state.vipData.value = item;
          }
        }
        state.userVips.value = result.userVips ?? [];
      }
      _startAutoPlay();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print('---${e.toString()}');
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 选择特权-单人
  void selectPrivilegeOne(int selectPrivilege){
    state.onePersonPrivilegeIndex.value = selectPrivilege;
    state.onePersonsPageController.jumpToPage(selectPrivilege);
  }

  /// 领取每日奖励
  void takeDailyAward(){
    Api.post((client) {
      return client.takeVipDailyAward('single_month');
    }).then((result) async {
      _showRewardsSequentially(result?.awards ?? [], 0);
      userManager.loadRedPointData();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 支付
  pay() async {
    var productId = state.vipData.value?.productId ?? '';
    var price = state.vipData.value?.price ?? 0;
    if(Platform.isAndroid){
      showVipBuyBottom(productId,'单人月卡',price).then((success){
        if(success != null && success){
          _showRewardsSequentially(state.vipData.value?.awards ?? [], 0);
        }
      });
    }else{
      try {
        final superProperty = await TDAnalytics.getPresetProperties();
        final report = {
          "refer_entrance": fishStoreLogic.state.frontEntranceName.value,
          "paid_payment": 'apple',
          "order_type": "单人月卡",
        };
        final result = await Api.post((client) => client.createVipOrder('APPLE',productId,'活动月卡充值', jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
        if (result == null) {
          MyToastUtil.showFormalToast("支付失败");
          return;
        }
        ssReportSSEEvent("vip_order_click",parameters: {
          "refer_entrance": fishStoreLogic.state.frontEntranceName.value,
          "paid_payment": 'apple',
          "order_type": "单人月卡",
          "order_id": result.orderId});
        showPublicNetWorkProgressDialog();
        state.mPayUtil.payApple(state.vipData.value!.productId!, result.orderId, _payResult);
      } catch (e) {
        MyToastUtil.showFormalToast("支付失败");
      }
    }
  }

  /// 支付结果
  _payResult(code, msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {
      _showRewardsSequentially(state.vipData.value?.awards ?? [], 0);
      MyToastUtil.showFormalToast("支付成功");
    } else {
      print("支付失败：${code}---${msg}");
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  /// 显示奖励弹窗
  void _showRewardsSequentially(List<Awards> rewards, int currentIndex) {
    if (currentIndex >= rewards.length) {
      // 所有奖励显示完毕，更新UI
      doHttpListVipGoods();

      userManager.loadFishCount();
      userManager.modifyProperty();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
      globalEvent().fire(FreshFishStoreEvent());
      globalEvent().fire(FreshStoneStoreEvent());
      return;
    }

    showGainRewardsDialog(rewards[currentIndex], isTo: false, endAction: (msg) {
      if(rewards[currentIndex].type == "furniture"){
        Get.find<UserManager>().loadMyFurniture();
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FURNITURE);
      }
      _showRewardsSequentially(rewards, currentIndex + 1);
    });
  }

  /// 切换到下一页
  void _nextPage() {
    if (!state.onePersonsPageController.hasClients) return;

    final currentPage = state.onePersonsPageController.page?.round() ?? 0;
    final nextPage = (currentPage + 1) % state.onePersonPrivilegeImageList.length;

    if (currentPage == state.onePersonPrivilegeImageList.length - 1) {
      // 从最后一页回到第一页
      state.onePersonsPageController.jumpToPage(0);
      state.onePersonPrivilegeIndex.value = 0;
    } else {
      // 正常滑动到下一页
      state.onePersonsPageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      state.onePersonPrivilegeIndex.value = nextPage;
    }
  }

  /// 重置自动轮播（手动滑动后重新计时）
  void resetAutoPlayTimer() {
    _startAutoPlay();
  }

  /// 暂停自动轮播
  void pauseAutoPlay() {
    _autoPlayTimer?.cancel();
    state.isTimerActive.value = false;
  }

  /// 恢复自动轮播
  void resumeAutoPlay() {
    _startAutoPlay();
  }

  /// 启动自动轮播
  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    state.isTimerActive.value = true;

    _autoPlayTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      _nextPage();
    });
  }

  /// 购买后立即获得的钻石数量
  int getBuyDiamondCount(){
    var num = 0;
    state.vipData.value?.awards?.forEach((item){
      if(item.type == 'stone'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 购买后立即获得的小鱼干数量
  int getBuyFishCount(){
    var num = 0;
    state.vipData.value?.awards?.forEach((item){
      if(item.type == 'fish'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 购买后立即获得专属家具数量
  int getBuyFurnitureCount(){
    var num = 0;
    state.vipData.value?.awards?.forEach((item){
      if(item.type == 'furniture'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 购买后立即获得专属家具图片
  String getBuyFurnitureImage(){
    var img = '';
    state.vipData.value?.awards?.forEach((item){
      if(item.type == 'furniture'){
        img = item.furniture?.img ?? '';
      }
    });
    return img;
  }

  /// 每日登录可获得的钻石数量
  int getLoginDiamondCount(){
    var num = 0;
    state.vipData.value?.dailyAwards?.forEach((item){
      if(item.type == 'stone'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 每日登录可获得的小鱼干数量
  int getLoginBuyFishCount(){
    var num = 0;
    state.vipData.value?.dailyAwards?.forEach((item){
      if(item.type == 'fish'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 每日登录可获得免广告券
  int getLoginAdCouponCount(){
    var num = 0;
    state.vipData.value?.dailyAwards?.forEach((item){
      if(item.type == 'ad_coupon'){
        num = item.count ?? 0;
      }
    });
    return num;
  }

  /// 返回按钮文案
  String getButtonText() {
    var str = '';
    if (state.vipData.value == null) return str;
    if(isVipActivated()){
      if(isTodayRewardReceived()){
        str = '¥${state.vipData.value?.price}续费';
      }else{
        str = '领取';
      }
    }else{
      str = '¥${state.vipData.value?.price}';
    }
    return str;
  }

  /// 检查用户今天是否已领取奖励
  bool isTodayRewardReceived() {
    if (state.vipData.value == null) return false;
    // 检查当前商品是否在用户会员列表中
    for (var userVip in state.userVips) {
      if (userVip.type == state.vipData.value?.type && userVip.hasTake == true) {
        return true;
      }
    }
    return false;
  }

  /// 检查用户是否拥有有效的单人月卡
  bool isVipActivated() {
    if (state.vipData.value == null) return false;

    // 检查当前商品是否在用户会员列表中
    for (var userVip in state.userVips) {
      if (userVip.type == state.vipData.value?.type) {
        // 将时间戳转换为DateTime对象
        final expireTime = DateTime.fromMillisecondsSinceEpoch(userVip.expire ?? 0);

        // 检查会员是否在有效期内
        return DateTime.now().isBefore(expireTime);
      }
    }
    return false;
  }

  /// 获取剩余天数
  int getRemainingDays() {
    for (var userVip in state.userVips) {
      if (userVip.type == state.vipData.value?.type && userVip.expire != null) {
        // 将时间戳转换为DateTime对象
        final expireTime = DateTime.fromMillisecondsSinceEpoch(userVip.expire!);

        // 计算剩余天数
        final remaining = expireTime.difference(DateTime.now()).inDays;
        return remaining > 0 ? remaining : 0;
      }
    }
    return 0;
  }

}
