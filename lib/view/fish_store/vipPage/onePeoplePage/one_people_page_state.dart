import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../bean/list_vip_good_bean.dart';
import '../../../../pay/pay_utils.dart';

class OnePeoplePageState {
  OnePeoplePageState() {
    ///Initialize variables
  }

  /// 单人月卡viewpage控制器
  var onePersonsPageController = PageController(viewportFraction: 0.9);
  /// 单人月卡背景旋转控制器
  late AnimationController onePersonsAnimationController;

  /// 双人特权选中下标
  var onePersonPrivilegeIndex = 0.obs;

  /// 单人人特权列表
  final List<String> onePersonPrivilegeList = [
    '免开屏广告特权',
    'Mika直播收益提升20%',
    '姨家百货随机8-9.5折',
    '月卡专属装修方案',
    '相册上限upup，速度upup',
    '自动清理免费使用'
  ];

  /// 双人特权图片列表
  final List<String> onePersonPrivilegeImageList = [
    'assets/images/vip_sr_bg_drtq6.webp',
    'assets/images/vip_sr_bg_drtq1.webp',
    'assets/images/vip_sr_bg_drtq4.webp',
    'assets/images/vip_sr_bg_drtq3.webp',
    'assets/images/vip_sr_bg_drtq5.webp',
    'assets/images/vip_sr_bg_drtq2.webp',
  ];

  var vipData = Rx<ListVipGoodItem?>(null);
  var userVips = <UserVipItem>[].obs;

  /// 支付
  late PayUtils mPayUtil;

  /// 定时器是否激活
  var isTimerActive = true.obs;
}
