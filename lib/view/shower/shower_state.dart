import 'dart:async';
import 'dart:ui';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';

class ShowerState {
  ShowerState() {
    ///Initialize variables
  }

  ///  当前进度 0.0 ~ 1.0
  var progress = 0.0.obs;

  ///  已滑动总时间（秒）
  var totalElapsedTime = 0.0.obs;

  ///  是否正在滑动
  var isSliding = false.obs;

  ///  滑动计时器
  Timer? slidingTimer;

  /// 洗澡刷子
  /// 记录滑动累计偏移量
  var dragOffset = Rx<Offset>(Offset.zero);

  /// 记录按下时的初始位置
  var startOffset = Rx<Offset>(Offset.zero);

  /// 动画控制器
  AnimationController? controller;

  /// 偏移量动画
  late Animation<Offset> offsetAnimation;

  /// 是否在洗澡（手势滑动）的过程中
  var isClean = false.obs;

  /// 进度条未走满的情况下，每5秒定时器
  Timer? promptTimer;
  var promptCounter = 0.obs;

  /// mika状态
  /// 0：脏，1：干净
  var mikaStatus = 0.obs;

  /// 动画是否释放
  var isControllerDisposed = false.obs;

  /// 在进行操作后设置为 false
  var isFirstTime = true.obs;

}
