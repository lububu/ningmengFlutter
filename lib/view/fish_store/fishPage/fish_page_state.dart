import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/diamond_to_fish_bean.dart';
import '../../../bean/fish_store.dart';

class FishPageState {
  FishPageState() {
    ///Initialize variables
  }

  late StreamSubscription? subscription;
  final ScrollController controller = ScrollController();

  /// 总鱼干
  var totalFish = 0.obs;

  /// 我的鱼干贡献度（进度条）
  var fishRewardProgress = 0.0.obs;

  /// 总消耗鱼干
  var totalSpendFish = 0.obs;

  ///我的鱼干败家度（进度条）
  var fishSpendProgress = 0.0.obs;

  /// 鱼干记录
  var recordList = RxList<Items>();

  /// 收获的鱼干
  var meMakeFish = 0.obs;
  var otherMakeFish = 0.obs;

  /// 花掉的鱼干
  var meSpendFish = 0.obs;
  var otherSpendFish = 0.obs;

  /// 鱼干奖励
  var fishCount = 0.obs;
  /// 鱼干奖励是否已领取
  var fishIsTake = false.obs;

  /// 视频奖励
  var videoRewardCount = 0.obs;
  /// 视频奖励是否已领取
  var videoIsTake = false.obs;

  /// 提示
  var tipsWord = "".obs;

  /// 钻石兑换鱼干配置列表
  var diamondToFishItemList = <DiamondToFishItem>[].obs;

}
