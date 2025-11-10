import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';

class AlreadyMonthMusicState {
  AlreadyMonthMusicState() {
    ///Initialize variables
  }

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 顶部文案
  final topStrs = [
    '三十天不长也不短',
    '却留下了许多珍贵的点点滴滴',
    '它们都被保存到这个录像带里面',
    '快点开康康吧',
  ];
  /// 是否显示文案
  var showText = false.obs;
  /// 文案动画
  var textAnimation = false.obs;

  /// 是否开始播放
  var isStartPlay = false.obs;

  /// 手指提示动画控制器
  late AnimationController fingerAnimationController;
  /// 手指提示是否显示
  var isFingerShow = true.obs;

  /// 音符动画控制器
  late AnimationController musicalNoteAnimationController;

}
