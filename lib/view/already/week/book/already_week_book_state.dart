import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/mika_footstep_by_time_bean.dart';

class AlreadyWeekBookState {
  AlreadyWeekBookState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满周数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 足迹
  var footprintList = <MikaFootstepByTimeItem>[].obs;

  /// 星期
  final weekDays = ['一', '二', '三', '四', '五', '六', '日'];

  /// 当前页码
  var currentPage = 0.obs;

  /// 是否点击翻页
  var isClickPageTurning = false.obs;

  /// 是否点击关书
  var isClickCloseBook = false.obs;

  /// 翻页动画控制器
  late AnimationController pageTurningAnimationController;

  /// 关书动画控制器
  late AnimationController closeBookAnimationController;

  /// 书本动画控制器
  late AnimationController bookAnimationController;
  /// 书本动画控制器（值）
  late Animation<double> bookAnimation;
  /// 书本透明度
  var bookOpacity = 0.0.obs;

  /// 第一页动画控制器
  late AnimationController firstPageAnimationController;
  /// 第一页动画控制器（值）
  late Animation<double> firstPageAnimation;
  /// 第一页透明度
  var firstPageOpacity = 0.0.obs;

  /// 第二页动画控制器
  late AnimationController secondPageAnimationController;
  /// 第二页动画控制器（值）
  late Animation<double> secondPageAnimation;
  /// 第二页透明度
  var secondPageOpacity = 0.0.obs;

  /// 第三页动画控制器
  late AnimationController thirdPageAnimationController;
  /// 第三页动画控制器（值）
  late Animation<double> thirdPageAnimation;
  /// 第三页透明度
  var thirdPageOpacity = 0.0.obs;

  /// 第四页动画控制器
  late AnimationController fourthPageAnimationController;
  /// 第四页动画控制器（值）
  late Animation<double> fourthPageAnimation;
  /// 第四页透明度
  var fourthPageOpacity = 0.0.obs;

  /// 第五页动画控制器
  late AnimationController fifthPageAnimationController;
  /// 第五页动画控制器（值）
  late Animation<double> fifthPageAnimation;
  /// 第五页透明度
  var fifthPageOpacity = 0.0.obs;

  /// 第一页翻页按钮动画控制器
  late AnimationController firstButAnimationController;
  /// 第一页翻页按钮动画控制器（值）
  late Animation<double> firstButAnimation;
  /// 第一页翻页按钮透明度
  var firstButOpacity = 0.0.obs;

  /// 第二页翻页按钮动画控制器
  late AnimationController secondButAnimationController;
  /// 第二页翻页按钮动画控制器（值）
  late Animation<double> secondButAnimation;
  /// 第二页翻页按钮透明度
  var secondButOpacity = 0.0.obs;

  /// 第三页翻页按钮动画控制器
  late AnimationController thirdButAnimationController;
  /// 第三页翻页按钮动画控制器（值）
  late Animation<double> thirdButAnimation;
  /// 第三页翻页按钮透明度
  var thirdButOpacity = 0.0.obs;

  /// 第四页翻页按钮动画控制器
  late AnimationController fourthButAnimationController;
  /// 第四页翻页按钮动画控制器（值）
  late Animation<double> fourthButAnimation;
  /// 第四页翻页按钮透明度
  var fourthButOpacity = 0.0.obs;

  /// 第五页翻页按钮动画控制器
  late AnimationController fifthButAnimationController;
  /// 第五页翻页按钮动画控制器（值）
  late Animation<double> fifthButAnimation;
  /// 第五页翻页按钮透明度
  var fifthButOpacity = 0.0.obs;

}
