import 'package:flutter/animation.dart';
import 'package:get/get_rx/get_rx.dart';

import '../../../../bean/mika_festivals_bean.dart';

class AlreadyMonthPhotoState {
  AlreadyMonthPhotoState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 桃心文案
  final peachHeartStrs = [
    '未来的日子还很长',
    '我们要一起记录更多回忆',
    '把照片墙塞得满满当当',
    '约好了就不准反悔哦'
  ];
  /// 桃心文案动画
  var startPeachHeartAnimation = false.obs;
  /// 桃心文案动画控制器
  late AnimationController peachHeartAnimationController;
  /// 桃心文案动画控制器（值）
  late Animation<double> peachHeartAnimation;
  /// 桃心文案透明度
  var peachHeartOpacity = 0.0.obs;
}
