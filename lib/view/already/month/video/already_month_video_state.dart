import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/mika_footstep_by_time_bean.dart';

class AlreadyMonthVideoState {
  AlreadyMonthVideoState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 足迹
  var footprintList = <MikaFootstepByTimeItem>[].obs;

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

  /// viewpage控制器
  final PageController pageController = PageController(viewportFraction: 0.55);

  /// 整体布局动画控制器
  late AnimationController viewAnimationController;
  /// 整体布局动画控制器（值）
  late Animation<double> viewAnimation;
  /// 整体布局透明度
  var viewOpacity = 0.0.obs;

  /// 下一页按钮动画控制器
  late AnimationController nextPageButAnimationController;
  /// 下一页按钮动画控制器（值）
  late Animation<double> nextPageButAnimation;
  /// 下一页翻页按钮透明度
  var nextPageButOpacity = 0.0.obs;
}
