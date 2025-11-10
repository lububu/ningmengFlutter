import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/list_vip_good_bean.dart';

class VipPageState {
  VipPageState() {
    ///Initialize variables
  }

  var onPageController = PageController();

  /// 当前页面下标
  var currentIndex = 0.obs;

  /// 单人月卡
  var oneVipData = Rx<ListVipGoodItem?>(null);

  /// 双人月卡
  var twoVipData = Rx<ListVipGoodItem?>(null);

  /// 月卡开通数据
  var userVips = <UserVipItem>[].obs;
}
