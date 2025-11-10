import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';

class AlreadyMonthJigsawState {
  AlreadyMonthJigsawState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 完成的图片索引列表
  var completeFixIndexList = <int>[].obs;

  /// 是否开始拼图
  var isStartFix = false.obs;

  /// 手指提示
  var showGuide = false.obs;
  /// 手指提示自动滑动动画
  late AnimationController autoFingerController;
  late Animation<Offset> autoFingerAnimation;
  /// 每2秒定时器
  late Timer promptTimer;
  var promptCounter = 0.obs;
  /// 手指提示动画是否释放
  var isFingerControllerDisposed = false.obs;

  /// 底部提示
  var tipsWord = "动动发财的小手！礼物就在眼前！".obs;

  /// 拼图布局上移动画控制器
  late AnimationController jigsawAnimationController;
  /// 拼图布局上移动画控制器（值）
  late Animation<double> jigsawAnimation;
  /// 拼图布局上移动画数值
  var jigsawTopValue = 168.h.obs;

  /// 拼图布局隐藏动画控制器
  late AnimationController jigsawOpacityAnimationController;
  /// 拼图布局隐藏动画控制器（值）
  late Animation<double> jigsawOpacityAnimation;
  /// 拼图布局隐藏动画数值
  var jigsawOpacityValue = 1.0.obs;

  /// 旋转背景图动画控制器
  late AnimationController rotateAnimationController;

  /// 遮罩布局显示动画控制器
  late AnimationController maskOpacityAnimationController;
  /// 遮罩布局显示动画控制器（值）
  late Animation<double> maskOpacityAnimation;
  /// 遮罩布局显示动画数值
  var maskOpacityValue = 0.0.obs;
}
