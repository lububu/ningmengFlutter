import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/phone/data/mi_circle_list_data.dart';

import '../../bean/sign_info.dart';

class PhoneState {
  PhoneState() {
    ///Initialize variables
  }

  ///手机界面选中索引
  final tabSelectIndex = 0.obs;

  ///剩余时间
  final surplusTime = "00 : 00".obs;

  ///仓库商品列表
  final phoneShopItems = RxList<Furniture>();

  final detailFurnitureHard = Rx<Furniture?>(null);
  var hardFurnitureType = "".obs;
  // final phoneShopItems = RxList<Furniture?>();
  ///显示详情弹窗
  final detailFurniture = Rx<Furniture?>(null);

  final freshGoodsNeedFishCount = 600.obs;

  var showFishNotEnoughDialog = false.obs;

  ///签到
  var todayIndex = 0.obs;
  var signCount = 0.obs;
  var rewardList = RxList<Awards>();
  var fullReward = Rx<Awards?>(null);
  var widgetStack = RxList<Widget>();
  ///满签是否已领取
  var hasFull = false.obs;
  ///是否显示补签弹窗
  var showPatchDialog = (-1).obs;

  ///如果不为空显示奖励结果弹窗
  var rewardResult = Rx<Awards?>(null);
  var rewardBeySign = false.obs;

  ///是否可以通过看广告刷新
  var adFreshEnable = true.obs;
  var adSurplusTime = "广告剩余：59:59".obs;

  ///展示直播界面
  var showLive = false.obs;
  var liveAlpha = 1.0.obs;

  ///强制只展示商品界面
  var forceShowGoodsPage = false.obs;

  ///直播名称
  var liveName = "Mika吃播大冒险".obs;
  var lottieIndex = 0.obs;

  var topCircleData = Rx<CircleItems?>(null);
  var chatMessages = RxList<Items>();
  var currentUserItem = RxList<Items>();
  var inTyping = false.obs;

  ///是否有未读的mi圈历史消息
  var hasUnReadMiCircle = false.obs;
  ///mi圈历史消息
  var messageHistory = RxList<CircleItems>();

  var liveRewardMultiple = 2.obs;
}
