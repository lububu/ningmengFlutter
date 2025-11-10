import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../bean/list_vip_good_bean.dart';
import '../../../../pay/pay_utils.dart';

class TwoPeoplePageState {
  TwoPeoplePageState() {
    ///Initialize variables
  }

  /// 双人月卡viewpage控制器
  var twoPersonsPageController = PageController(viewportFraction: 0.9);
  /// 双人月卡背景旋转控制器
  late AnimationController twoPersonsAnimationController;

  /// 双人特权选中下标
  var twoPersonPrivilegeIndex = 0.obs;

  /// 双人特权列表
  final List<String> twoPersonPrivilegeList = [
    '双人免开屏广告特权',
    '双人Mika直播收益提升20%',
    '双人姨家百货随机8-9.5折',
    '双人月卡专属装修方案',
    '双人相册上限upup，速度upup',
    '自动清理免费使用'
  ];

  /// 双人特权图片列表
  final List<String> twoPersonPrivilegeImageList = [
    'assets/images/vip_sr_bg_srtq1.webp',
    'assets/images/vip_sr_bg_srtq6.webp',
    'assets/images/vip_sr_bg_srtq3.webp',
    'assets/images/vip_sr_bg_srtq4.webp',
    'assets/images/vip_sr_bg_srtq2.webp',
    'assets/images/vip_sr_bg_srtq5.webp',
  ];

  /// 双人月卡数据
  var vipData = Rx<ListVipGoodItem?>(null);
  var userVips = <UserVipItem>[].obs;

  /// 支付
  late PayUtils mPayUtil;

  /// 定时器是否激活
  var isTimerActive = true.obs;
}
