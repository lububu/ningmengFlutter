import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../event/home_refresh_event.dart';
import '../../model/create_diary_mood_bean.dart';

class HomeState {
  HomeState() {
    ///Initialize variables
  }

  late StreamSubscription<HomeRefreshEvent> subscription;

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 底部原生导航高度（如系统底部黑条）
  var bottomNaviHeight = 0.0.obs;

  /// 屏幕宽度
  var screenWidth = 0.0.obs;

  /// 是否匹配
  var isMatched = false.obs;

  /// 对方日记列表
  var otherSideItems = <CreateDiaryMoodBean>[].obs;

  /// 自己日记列表
  var mySideItems = <CreateDiaryMoodBean>[].obs;

  /// 星期文字列表
  var weekStrs = ["周一", "周二", "周三", "周四", "周五", "周六", "周日"];

  /// 星期列表
  final List<Widget> weekItems = [];

  /// 自己信息
  var mName = 'Mika'.obs;
  var mSex = ''.obs;
  var mBirthday = ''.obs;
  var mConstellation = ''.obs;
  var mHead = ''.obs;

  /// 对方信息
  var otherName = ''.obs;
  var otherBirthday = ''.obs;
  var otherConstellation = ''.obs;
  var otherHead = ''.obs;

  /// 领证日期
  var receiveStr = ''.obs;

  /// 今天日期
  var toDay = ''.obs;
  var toYearMonth = ''.obs;

  /// 当天写日记类型：0都没有写、1仅对方写、2仅自己写、3双方都写
  var writeDiaryType = 0.obs;
}
