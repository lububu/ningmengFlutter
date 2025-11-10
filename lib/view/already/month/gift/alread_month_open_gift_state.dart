import 'package:flutter/animation.dart';
import 'package:get/get_rx/get_rx.dart';

import '../../../../bean/mika_festivals_bean.dart';

class AlreadMonthOpenGiftState {
  AlreadMonthOpenGiftState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 拆礼物动画控制器
  late AnimationController lookForAnimationController;
}
