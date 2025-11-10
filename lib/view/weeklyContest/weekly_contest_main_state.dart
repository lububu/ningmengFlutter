import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../bean/current_activity_bean.dart';

class WeeklyContestMainState {
  WeeklyContestMainState() {
    ///Initialize variables
  }

  final PageController pageController = PageController();

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 页面下标
  var currentIndex = 0.obs;

  /// 传进来的页面名称（表示首页点击了哪个）图纸工坊design、主题周赛join、人气投票vote
  var pageName = ''.obs;

  /// 传进来的当期主题周赛数据
  var competitionList = <CurrentActivityItem>[].obs;
}
