import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';

class AlreadyWeekMusicState {
  AlreadyWeekMusicState() {
    ///Initialize variables
  }

  /// 满周数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 顶部文案
  final topStrs = [
    '七天对于人类来说，很短暂很平常',
    '可对我来说，每一刻都很珍贵难忘',
    '谢谢你们给了我一个温暖的家、愿意陪着我玩耍、和我分享你们的生活',
    '遇见你们真好呀~',
  ];
  /// 是否显示文案
  var showText = false.obs;
  /// 文案动画
  var textAnimation = false.obs;

  /// 是否开始动画
  var isStartAnimation = false.obs;

  /// 唱针动画控制器
  late AnimationController needleController;
  /// 唱针动画控制器（值）
  late Animation<double> needleAnimation;
  /// 唱针角度
  var needleRotation = 0.0.obs;

  /// 唱片旋转动画控制器
  late AnimationController recordController;
  /// 唱片旋转动画（值）
  late Animation<double> recordAnimation;
  /// 唱片旋转角度
  var recordRotation = 0.0.obs;

  /// 进度条动画控制器
  late AnimationController progressController;
  /// 进度条动画（值）
  late Tween<double> progressTween;
  /// 进度条值
  var progress = 0.0.obs;

  /// 手指提示动画控制器
  late AnimationController fingerAnimationController;
  /// 手指提示是否显示
  var isFingerShow = true.obs;

  /// 当前播放时间（秒）
  var currentTime = 0.obs;
  /// 计时器
  late Timer timer;

}
