import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../bean/current_activity_good_bean.dart';
import '../../../pay/pay_utils.dart';

class BlueprintPageState {
  BlueprintPageState() {
    ///Initialize variables
  }

  /// 背景旋转控制器
  var rotateAnimationControllerList = <AnimationController>[].obs;

  /// 提示
  var tipsWord = "".obs;

  /// 图纸数据
  var currentActivityGoodBean = Rx<CurrentActivityGoodBean?>(null);

  /// 图纸数据-用于排序
  var sortItemList = <CurrentActivityGoodItem>[].obs;

  /// 倒计时
  var countdownText = "".obs;

}
