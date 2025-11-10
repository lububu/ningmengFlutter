import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/diamond_page_buy_bean.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../../../app.dart';
import '../../../bean/pay_order_data.dart';
import '../../../bean/sign_contract_result.dart';
import '../../../constant/ColorUtil.dart';
import '../../../dialog/diamond_buy_bottom.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../dialog/public_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../main.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../pay/pay_utils.dart';
import '../../../pigeon/ad_service.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../../../utils/channel/ad_utils.dart';
import '../../../utils/channel/method_channel_util.dart';
import '../logic.dart';
import 'diamond_page_state.dart';

class DiamondPageLogic extends GetxController {
  final DiamondPageState state = DiamondPageState();
  final UserManager userManager = Get.find<UserManager>();
  final fishStoreLogic = Get.find<FishStoreLogic>();

  var page = 1;
  var noMoreData = false;
  var inRequest = false;

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("shop_im",parameters: {"page_name":"钻石商店","refer_entrance": fishStoreLogic.state.frontEntranceName.value});

    ssReportSSEEvent("ad_entrance_im", parameters: {
      "advertising_name": '钻石商店转盘',
      "advertising_type": "激励"
    });

    state.mPayUtil = PayUtils();

    state.tipsWord.value = [
      "小鱼干、钻石和所有家具是你们的共同财产哦",
      "完成Mika任务清单可以获取更多小鱼干和钻石",
      "若认为小鱼干、钻石数量不对时，可以来商店看流水哦",
      "暂时只支持查看7天的流水哦"
    ].random();

    showPublicNetWorkProgressDialog();
    Future.wait([
      _doHttpGetRoulette(),
      _doHttpListStoneGoods(),
      _requestListData(),
    ]).then((_) {
      closeProgressDialog();
    }).catchError((e) {
      closeProgressDialog();
    });

    state.subscription = globalEvent().on<FreshStoneStoreEvent>().listen((v) {
      _freshData();
    });

    state.controller.addListener(onScroll);
  }

  @override
  void onClose() {
    super.onClose();
    state.controller.dispose();
    state.subscription?.cancel();
    state.fortuneSelectedController.close();
    state.coolDownTimer?.cancel();
    state.mPayUtil.dispose();
  }

  /// 滚动到底部
  onScroll() {
    print("scroll：${state.controller.position.extentAfter}");
    if (state.controller.position.extentAfter == 0) {
      _requestListData();
    }
  }

  /// 获取抽奖转盘数据
  Future<void> _doHttpGetRoulette() async {
    Api.post((client) {
      return client.getRoulette();
    }).then((result) {
      state.diamondRouletteBean.value = result;
      initFortuneWheel();

      // 恢复冷却状态
      _restoreCoolDown();
    },).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取购买列表
  Future<void> _doHttpListStoneGoods() async {
    Api.post((client) {
      return client.listStoneGoods();
    }).then((result) {
      if (result == null) return;

      final items = result.items;
      if (items == null || items.isEmpty) {
        state.diamondPageBuyBean.value = result;
        return;
      }

      if (result.hasTaken == true) {
        final freeItemIndex = items.indexWhere((item) => item.price == 0);
        if (freeItemIndex != -1) {
          final freeItem = items.removeAt(freeItemIndex);
          items.add(freeItem);
        }
      }

      state.diamondPageBuyBean.value = result;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 刷新数据
  _freshData() {
    page = 1;
    noMoreData = false;
    _requestListData();
  }

  /// 关闭加载弹窗
  Future<void> closeProgressDialog() async {
    if (Get.isDialogOpen == true && Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
      await Future.delayed(const Duration(milliseconds: 100));
      Get.back();
    }
  }

  /// 钻石流水列表
  Future<void> _requestListData()  async {
    if (noMoreData || inRequest) {
      return;
    }
    inRequest = true;
    Api.postWithBase((client) => client.pageStoneItems(page)).then((result) {
      inRequest = false;
      if (result?.code == 200) {
        final data = result?.data;
        if (data != null) {
          final record = data.items;
          if ((record?.length ?? 0) < 10) {
            noMoreData = true;
          }
          if (page == 1) {
            state.diamondList.clear();
          }
          if (record?.isNotEmpty == true) {
            state.diamondList.addAll(record!);
          }
        }
        page++;
      }
    }).catchError((e) {
      inRequest = false;
      print("鱼干商店出错:${e.toString()}");
    });
  }

  /// 初始化抽奖
  void initFortuneWheel() {
    for(var i = 0; i < state.diamondRouletteBean.value!.items!.length; i++){
      state.lotteryList.add(
        FortuneItem(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 50.w,),
              RotatedBox(
                quarterTurns: 9,
                child: Image.asset(
                  state.diamondRouletteBean.value!.items![i].type == 'stone' ? 'assets/images/fish_store_img1.webp' : 'assets/images/diamond_page_fish.webp',
                  width: 20.w,
                  height: 20.w,
                ),
              ),
              SizedBox(width: 6.w,),
              RotatedBox(
                quarterTurns: 9,
                child: Text(
                  '${state.diamondRouletteBean.value!.items![i].num}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B,
                  ),
                ),
              ),
            ],
          ),
          style: FortuneItemStyle(
            color: i.isOdd ? ColorUtil.color_FFD493 : ColorUtil.color_FFFFCE4,
            borderWidth: 0
          ),
        )
      );
    }
  }

  /// item点击事件
  void itemClick(int index) {
    if (globalStoreData.isChildWheelSpinning.value) {
      return;
    }

    if(state.diamondPageBuyBean.value!.items![index].price == 0){
      getFree(index);
    }else{
      pay(index);
    }
  }

  /// 支付
  var selectIndex = -1;
  pay(int index) async {
    if(Platform.isAndroid){
      showDiamondBuyBottom(index, state.diamondPageBuyBean.value!).then((stone){
        if(stone != null) {
          refreshAndNotify(stone,index);
        }
      });
    }else {
      selectIndex = index;
      try {
        var productId = state.diamondPageBuyBean.value!.items![selectIndex].productId!;
        final superProperty = await TDAnalytics.getPresetProperties();
        final report = {
          "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
          "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
          "coins_type": "钻石",
          "coins_name": "钻石${state.diamondPageBuyBean.value!.items![index].price}",
          "coins_price": "${state.diamondPageBuyBean.value!.items![index].price}元",
          "coins_num": !state.diamondPageBuyBean.value!.items![index].isFirstPay(state.diamondPageBuyBean.value?.paidProductIds) ? (state.diamondPageBuyBean.value!.items![index].stone! * 2) : (state.diamondPageBuyBean.value!.items![index].stone),
          "coins_pay_type" : "apple",
        };
        final result = await Api.post((client) => client.createStoneOrder('APPLE',productId,'商店钻石购买', jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
        if (result == null) {
          MyToastUtil.showFormalToast("支付失败");
          return;
        }
        ssReportSSEEvent("coins_order_click",
            parameters: {
              "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
              "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
              "coins_type": "钻石",
              "coins_name": "钻石${state.diamondPageBuyBean.value!.items![index].price}",
              "coins_price": "${state.diamondPageBuyBean.value!.items![index].price}元",
              "coins_num": !state.diamondPageBuyBean.value!.items![index].isFirstPay(state.diamondPageBuyBean.value?.paidProductIds) ? (state.diamondPageBuyBean.value!.items![index].stone! * 2) : (state.diamondPageBuyBean.value!.items![index].stone),
              "coins_pay_type" : "apple",
              "order_id" : result.orderId
            });
        showPublicNetWorkProgressDialog();
        state.mPayUtil.payApple(state.diamondPageBuyBean.value!.items![selectIndex].productId!, result.orderId, _payResult);
      } catch (e) {
        MyToastUtil.showFormalToast("支付失败");
      }
    }
  }

  /// 支付结果
  _payResult(code, msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {
      var stone = !state.diamondPageBuyBean.value!.items![selectIndex].isFirstPay(state.diamondPageBuyBean.value?.paidProductIds ?? []) ? (state.diamondPageBuyBean.value!.items![selectIndex].stone!) * 2 : state.diamondPageBuyBean.value!.items![selectIndex].stone!;
      refreshAndNotify(stone,selectIndex);
      MyToastUtil.showFormalToast("支付成功");
    } else {
      print("支付失败：${code}---${msg}");
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  /// 钻石刷新和通知
  refreshAndNotify(int stone, int index) {
    state.diamondPageBuyBean.value?.paidProductIds?.add(state.diamondPageBuyBean.value!.items![index].productId ?? '');
    state.diamondPageBuyBean.refresh();
    showGainRewardsDialog(Awards('stone',count: stone), isTo: false, endAction: (msg) {
      userManager.loadFishCount();
      userManager.modifyProperty();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
      _freshData();
    });
  }

  /// 免费领取
  getFree(int index){
    if(state.diamondPageBuyBean.value!.hasTaken!){
      return;
    }
    var fish = state.diamondPageBuyBean.value!.items![index].fish!;
    Api.post((client) {
      return client.takeStoneGood(state.diamondPageBuyBean.value!.items![index].productId!);
    }).then((result) async {
      showGainRewardsDialog(Awards('fish',count: fish), isTo: false, endAction: (msg) {
        userManager.modifyProperty(fish: result!.fish!);
        _freshData();
        userManager.loadRedPointData();

        state.diamondPageBuyBean.update((value){
          value!.hasTaken = true;
          final currentItems = value.items!;
          final freeItem = currentItems[index];
          value.items = [
            ...currentItems.sublist(0, index),
            ...currentItems.sublist(index + 1),
            freeItem,
          ];
        });
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 开始抽奖
  void startLottery() {
    if (globalStoreData.isChildWheelSpinning.value) {
      return;
    }

    if (state.diamondRouletteBean.value?.remainTimes == 0) {
      MyToastUtil.showFormalToast("请明天再来哦");
      state.lotteryButtonStatus.value = 3;
      return;
    }

    if (state.isCoolDown.value) {
      MyToastUtil.showFormalToast("冷却时间结束再来哦");
      state.lotteryButtonStatus.value = 1;
      return;
    }

    switch (state.lotteryButtonStatus.value) {
      case 0:
        // 免费抽奖
        doHttpLottery(null,true);
        break;
      case 2:
        // 广告抽奖
        ssReportSSEEvent('ad_request_user',
            parameters: {'advertising_name': '钻石商店转盘', 'advertising_type': '激励广告'});
        AdUtils.showAdWithExtra("钻石商店转盘", (model) {
          doHttpLottery(model,false);
        }, (code, message) {
          MyToastUtil.showFormalToast("未领取奖励");
        });
        break;
      default:
        break;
    }
  }

  /// 转换数字
  double? _safeParseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  /// 抽奖接口
  void doHttpLottery(AdModel? model, bool isAd) {
    globalStoreData.isChildWheelSpinning.value = true;

    String? adId = model?.extra?['advertising_requestid']?.toString();
    double? ecpm = _safeParseDouble(model?.extra?['advertising_ecpm']);
    String? data = model?.extra?['data']?.toString();

    Api.post((client) {
      return client.rouletteLottery(isAd, adId, ecpm, data);
    }).then((result) {
      // 根据返回的奖品类型和数量找到对应的下标
      final prizeType = result?.awards![0].type;
      final prizeCount = result?.awards![0].count;
      final items = state.diamondRouletteBean.value?.items;
      int foundIndex = 13;
      for (int i = 0; i < items!.length; i++) {
        final item = items[i];
        if (item.type == prizeType && item.num == prizeCount) {
          foundIndex = i;
          break;
        }
      }
      state.currentSelectedIndex.value = foundIndex;

      // 通知转盘开始旋转到选中的奖品
      state.fortuneSelectedController.add(state.currentSelectedIndex.value);

      if(isAd){
        final prizeType = state.diamondRouletteBean.value!.items![state.currentSelectedIndex.value].type;
        final prizeNum = state.diamondRouletteBean.value!.items![state.currentSelectedIndex.value].num;
        ssReportSSEEvent("ad_award_get", parameters: {"advertising_name": "钻石商店转盘", "award": "$prizeType$prizeNum"});
      }

      // 获取奖品类型和数量
      print('钻石转盘抽奖：$prizeCount${prizeType == 'stone' ? '钻石' : '小鱼干'}');
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('抽奖失败，请重试');
      }
    });
  }

  /// 处理抽奖结果
  void handleLotteryResult(bool isAd) {
    globalStoreData.isChildWheelSpinning.value = false;

    // 获取奖品类型和数量
    final prizeType = state.diamondRouletteBean.value!.items![state.currentSelectedIndex.value].type;
    final prizeNum = state.diamondRouletteBean.value!.items![state.currentSelectedIndex.value].num;

    // 更新小红点
    if(state.lotteryButtonStatus.value == 0){
      userManager.loadRedPointData();
    }

    // 更新剩余次数
    state.diamondRouletteBean.update((val) {
      val?.remainTimes = (val.remainTimes ?? 0) - 1;
      val?.hasTaken = true;
    });

    // 开始冷却
    if (isAd) {
      _startCoolDown();
    }

    upLotteryButtonStatus();

    // 显示抽奖结果
    Awards awards = Awards(prizeType, count: prizeNum);
    showGainRewardsDialog(awards, isTo: false, endAction: (msg) {
      if(prizeType == 'fish'){
        userManager.loadFishCount();
        userManager.modifyProperty();
        globalEvent().fire(FreshFishStoreEvent());
      }else if(prizeType == 'stone'){
        userManager.loadFishCount();
        userManager.modifyProperty();
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
        _freshData();
      }
    });
  }

  /// 开始冷却
  /// 开始冷却
  void _startCoolDown() {
    // 设置冷却结束时间为1小时后
    final endTime = DateTime.now().add(const Duration(hours: 1));
    state.coolDownEndTime.value = endTime;
    state.isCoolDown.value = true;

    // 保存冷却状态到持久化存储
    _saveCoolDownState(endTime);

    // 立即计算剩余时间并设置初始值
    final now = DateTime.now();
    final remaining = endTime.difference(now);
    state.coolDownRemainTime.value = formatDuration(remaining); // 格式化时间

    // 启动计时器更新剩余时间
    state.coolDownTimer?.cancel();
    state.coolDownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      if (endTime.isAfter(now)) {
        final remain = endTime.difference(now);
        state.coolDownRemainTime.value = formatDuration(remain);
      } else {
        state.isCoolDown.value = false;
        timer.cancel();
        _clearCoolDownState();
        upLotteryButtonStatus();
      }
    });
  }

  /// 保存冷却状态
  void _saveCoolDownState(DateTime endTime) {
    MySPUtil.set(DiamondPageState.coolDownKey, endTime.millisecondsSinceEpoch);
  }

  /// 清除冷却状态
  void _clearCoolDownState() {
    MySPUtil.remove(DiamondPageState.coolDownKey);
  }

  /// 恢复冷却状态
  /// 恢复冷却状态
  void _restoreCoolDown() async {
    final savedTimeMillis = MySPUtil.get(DiamondPageState.coolDownKey);
    if (savedTimeMillis != null) {
      final savedTime = DateTime.fromMillisecondsSinceEpoch(savedTimeMillis);

      // 检查冷却是否已过期
      if (savedTime.isAfter(DateTime.now())) {
        state.coolDownEndTime.value = savedTime;
        state.isCoolDown.value = true;

        // 立即计算剩余时间并设置初始值
        final now = DateTime.now();
        final remaining = savedTime.difference(now);
        state.coolDownRemainTime.value = formatDuration(remaining);

        // 启动计时器
        state.coolDownTimer?.cancel();
        state.coolDownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          final now = DateTime.now();
          if (savedTime.isAfter(now)) {
            final remain = savedTime.difference(now);
            state.coolDownRemainTime.value = formatDuration(remain);
          } else {
            state.isCoolDown.value = false;
            timer.cancel();
            _clearCoolDownState();
            upLotteryButtonStatus();
          }
        });
      } else {
        // 冷却已过期，清除状态
        _clearCoolDownState();
        upLotteryButtonStatus();
      }
    }
    upLotteryButtonStatus();
  }

  /// 格式化时间
  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// 更新抽奖按钮状态
  void upLotteryButtonStatus() {
    final bean = state.diamondRouletteBean.value;
    if (bean == null) return;

    // 检查剩余次数
    if (bean.remainTimes == 0) {
      state.lotteryButtonStatus.value = 3; // 次数用完
      return;
    }

    // 检查冷却状态
    if (state.isCoolDown.value) {
      state.lotteryButtonStatus.value = 1; // 冷却中
      return;
    }

    // 是否为免费抽奖
    if (!bean.hasTaken! && bean.remainTimes! > 0) {
      state.lotteryButtonStatus.value = 0; // 免费抽奖
    } else {
      state.lotteryButtonStatus.value = 2; // 需要看广告抽奖
    }
  }
}
