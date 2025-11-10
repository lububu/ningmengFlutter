import 'package:flutter/animation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../../bean/design_make_bean.dart';

class MakeLoopState {
  MakeLoopState() {
    ///Initialize variables
  }

  var designMakeBeanList = <DesignMakeItem>[].obs;

  /// Lottie控制器（第一段动画）
  late AnimationController firstAnimationController;

  /// 是否显示获取的家具信息
  var isShowFurnitureInfo = false.obs;

  /// Lottie控制器（第二段动画）
  late AnimationController twoAnimationController;

  /// 第二段动画
  var twoLottieUrl = ''.obs;

  /// 是否显示第二段动画
  var isShowTwoLottie = false.obs;

  /// 用于家具信息缩放动画的控制器
  late AnimationController furnitureScaleController;

  /// 缩放动画值
  Animation<double>? furnitureScaleAnimation;

  /// 循环下标 - 从0开始
  var loopIndex = 0.obs;
}
