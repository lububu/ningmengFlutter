import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:get/get.dart';

import '../../../bean/diamond_page_buy_bean.dart';
import '../../../bean/diamond_roulette_bean.dart';
import '../../../bean/stone_store_bean.dart';
import '../../../pay/pay_utils.dart';

class DiamondPageState {
  DiamondPageState() {
    ///Initialize variables
  }

  late StreamSubscription? subscription;

  StreamController<int> fortuneSelectedController = StreamController<int>.broadcast();

  final ScrollController controller = ScrollController();

  /// 转盘列表
  var lotteryList = <FortuneItem>[].obs;
  /// 转盘抽奖配置
  var diamondRouletteBean = Rx<DiamondRouletteBean?>(null);
  /// 抽到的奖品索引
  var currentSelectedIndex = 13.obs;

  /// 购买钻石列表
  var diamondPageBuyBean = Rx<DiamondPageBuyBean?>(null);

  /// 钻石流水记录
  var diamondList = RxList<Items>();

  /// 提示
  var tipsWord = "".obs;

  /// 抽奖相关
  /// 冷却结束时间
  var coolDownEndTime = DateTime.now().obs;
  /// 是否处于冷却状态
  var isCoolDown = false.obs;
  /// 冷却计时器
  Timer? coolDownTimer;
  /// 冷却剩余时间显示
  var coolDownRemainTime = ''.obs;
  /// 抽奖本地存储key
  static const String coolDownKey = 'lottery_cool_down_end';
  /// 抽奖按钮状态，0：免费、1：冷却中、2：看广告抽奖、3：当日抽奖次数用完
  var lotteryButtonStatus = 4.obs;

  /// 支付
  late PayUtils mPayUtil;
}
