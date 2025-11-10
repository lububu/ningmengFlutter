import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../bean/fish_store.dart';

class FishStoreState {
  FishStoreState() {
    ///Initialize variables
  }

  late PageController pageController;

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// ViewPager页码
  var pageIndex = 0.obs;

  /// 提示
  var tipsWord = "".obs;

  /// 图纸图片
  var blueprintImg = "".obs;

  /// 图纸数量
  var blueprintCount = 0.obs;

  /// 前置入口名称
  var frontEntranceName = "".obs;
}
