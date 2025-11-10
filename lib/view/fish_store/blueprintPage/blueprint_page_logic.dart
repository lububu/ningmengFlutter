import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:mika/utils/collection_extention.dart';

import '../../../app.dart';
import '../../../bean/current_activity_good_bean.dart';
import '../../../bean/sign_contract_result.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/blueprint_buy_bottom.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../main.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../pay/pay_utils.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../logic.dart';
import 'blueprint_page_state.dart';

class BlueprintPageLogic extends GetxController with SingleGetTickerProviderMixin{
  final BlueprintPageState state = BlueprintPageState();
  final UserManager userManager = Get.find<UserManager>();
  final fishStoreLogic = Get.find<FishStoreLogic>();

  /// 倒计时定时器
  Timer? _countdownTimer;

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("shop_im",parameters: {"page_name":"图纸商店","refer_entrance": fishStoreLogic.state.frontEntranceName.value});

    state.tipsWord.value = [
      "小鱼干、钻石和所有家具是你们的共同财产哦",
      "完成Mika任务清单可以获取更多小鱼干和钻石",
      "若认为小鱼干、钻石数量不对时，可以来商店看流水哦",
      "暂时只支持查看7天的流水哦"
    ].random();

    _doHttpCurrentActivityGoods();
  }

  @override
  void onClose() {
    super.onClose();
    for (var element in state.rotateAnimationControllerList) {
      element.dispose();
    }
    _countdownTimer?.cancel();
  }

  /// 初始化Item旋转背景
  void initItemRotateBg() {
    for (var controller in state.rotateAnimationControllerList) {
      controller.dispose();
    }
    state.rotateAnimationControllerList.clear();

    final itemCount = state.currentActivityGoodBean.value?.items?.length ?? 0;
    for(var i = 0; i < itemCount; i++){
      state.rotateAnimationControllerList.add(
          AnimationController(
            value: 0,
            vsync: this,
            duration: const Duration(seconds: 5),
          )..repeat()
      );
    }

    print('${state.rotateAnimationControllerList.length}---');
  }

  /// 获取图纸列表
  _doHttpCurrentActivityGoods() {
    Api.post((client) {
      return client.currentActivityGoods();
    }, isShowDialog: true).then((result) async {
      if (result == null) return;
      state.currentActivityGoodBean.value = result;
      state.sortItemList.value = result.items ?? [];
      _sortItems();
      initItemRotateBg();
      _startCountdown();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print('${e.toString()}---');
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 活动结束刷新数据
  void refreshData() {
    _doHttpCurrentActivityGoods();
  }

  /// 开始倒计时
  void _startCountdown() {
    // 立即更新一次
    _updateCountdown();
    // 每秒更新一次
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateCountdown();
    });
  }

  /// 更新倒计时文本
  void _updateCountdown() {
    final activity = state.currentActivityGoodBean.value?.activity;
    if (activity == null) return;

    final now = DateTime.now();
    final endTime = DateTime.fromMillisecondsSinceEpoch(activity.endTime!);

    // 计算剩余时间
    final difference = endTime.difference(now);

    // 格式化倒计时文本
    state.countdownText.value = _formatCountdown(difference);

    if (difference.isNegative || difference.inSeconds == 0) {
      // 活动结束，刷新数据
      _countdownTimer?.cancel();
      refreshData();
    }
  }

  /// 格式化倒计时文本
  String _formatCountdown(Duration duration) {
    if (duration.isNegative) {
      return "";
    }

    final totalSeconds = duration.inSeconds;

    // ≥1天
    if (totalSeconds >= 86400) {
      final days = totalSeconds ~/ 86400;
      final hours = (totalSeconds % 86400) ~/ 3600;
      return "${days.toString().padLeft(2, '0')}天${hours.toString().padLeft(2, '0')}时";
    }
    // ≥1小时
    else if (totalSeconds >= 3600) {
      final hours = totalSeconds ~/ 3600;
      final minutes = (totalSeconds % 3600) ~/ 60;
      return "${hours.toString().padLeft(2, '0')}时${minutes.toString().padLeft(2, '0')}分";
    }
    // ≥1分钟
    else if (totalSeconds >= 60) {
      final minutes = totalSeconds ~/ 60;
      final seconds = totalSeconds % 60;
      return "${minutes.toString().padLeft(2, '0')}分${seconds.toString().padLeft(2, '0')}秒";
    }
    // <1分钟
    else {
      return "$totalSeconds秒";
    }
  }

  /// item点击事件
  void itemClick(int index) {
    if(state.currentActivityGoodBean.value!.items![index].price == 0){
      getFree(index);
    }else{
      pay(index);
    }
  }

  /// 支付
  pay(int index){
    final payCount = state.currentActivityGoodBean.value?.items?[index].payCount ?? 0;
    final limitNum = state.currentActivityGoodBean.value?.items?[index].limitNum ?? 0;
    if(limitNum == 0 || payCount < limitNum){
      showBlueprintBuyBottom(index, state.currentActivityGoodBean.value!).then((success){
        if (success != null && success) {
          final item = state.currentActivityGoodBean.value!.items![index];

          // 创建奖励列表（按stone->fish->coupon顺序）
          final rewards = [
            if (item.stone != null && item.stone! > 0)
              Awards('stone', count: item.stone!),
            if (item.fish != null && item.fish! > 0)
              Awards('fish', count: item.fish!),
            if (item.coupon != null && item.coupon! > 0)
              Awards('coupon', count: item.coupon!, couponName: state.currentActivityGoodBean.value!.activity!.name, couponImg: state.currentActivityGoodBean.value!.theme!.ticketImg!),
          ];

          _showRewardsSequentially(rewards, 0, index);
        }
      });
    }
  }

  /// 显示奖励弹窗
  void _showRewardsSequentially(List<Awards> rewards, int currentIndex, int itemIndex) {
    if (currentIndex >= rewards.length) {
      // 所有奖励显示完毕，更新UI
      _doHttpCurrentActivityGoods();
      fishStoreLogic.doHttpCurrentActivityGoods();
      userManager.loadPackageData();
      userManager.loadFishCount();
      userManager.modifyProperty();
      return;
    }

    showGainRewardsDialog(rewards[currentIndex], isTo: false, endAction: (msg) {
      _showRewardsSequentially(rewards, currentIndex + 1, itemIndex);
    });
  }

  /// 免费领取
  getFree(int index){
    if(state.currentActivityGoodBean.value!.hasTaken!){
      return;
    }

    var fish = state.currentActivityGoodBean.value!.items![index].fish;
    Api.post((client) {
      return client.takeGood(state.currentActivityGoodBean.value!.items![index].id!);
    }).then((result) async {
      showGainRewardsDialog(Awards('fish',count: fish), isTo: false, endAction: (msg) {
        userManager.modifyProperty(fish: result?.fish ?? 0);
        globalEvent().fire(FreshFishStoreEvent());

        userManager.loadRedPointData();

        state.currentActivityGoodBean.update((value){
          value!.hasTaken = true;
        });

        _doHttpCurrentActivityGoods();
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 排序
  void _sortItems() {
    final items = state.sortItemList;
    if (items.isEmpty) return;

    List<CurrentActivityGoodItem> group1 = []; // 免费未达到限购
    List<CurrentActivityGoodItem> group2 = []; // 付费未达到限购
    List<CurrentActivityGoodItem> group3 = []; // 免费达到限购
    List<CurrentActivityGoodItem> group4 = []; // 付费达到限购

    for (var item in items) {
      if (item.price == 0) {
        if (!(state.currentActivityGoodBean.value?.hasTaken ?? false)) {
          group1.add(item);
        } else {
          item.isShowOverlay = true;
          group3.add(item);
        }
      } else {
        // 当limitNum为0时视为不限购，始终放入未达到限购组
        if (item.limitNum == 0 || item.payCount! < item.limitNum!) {
          group2.add(item);
        } else {
          item.isShowOverlay = true;
          group4.add(item);
        }
      }
    }

    state.currentActivityGoodBean.value?.items = [...group1, ...group2, ...group3, ...group4];
  }
}
