// ========== calendar_state.dart ==========
import 'dart:async';
import 'dart:ui';

import 'package:get/get.dart';

import '../../../bean/calendar_bean.dart';
import '../../../event/home_refresh_event.dart';

class CalendarState {
  CalendarState() {
    ///Initialize variables
  }

  late StreamSubscription<RefreshDiaryEvent> subscription;

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 当前季节
  var season = "".obs;
  /// 当前季节颜色
  var seasonColor = Rx<Color?>(null);
  /// 当前季节图片
  var seasonImage = "".obs;

  /// 当前月份
  var month = 0.obs;
  /// 当前年份
  var year = 0.obs;

  /// ViewPager高度
  var pageHeight = 0.0.obs;
  /// ViewPager页数
  var pageCount = 0.obs;

  /// 星期
  final weekDays = ['一', '二', '三', '四', '五', '六', '日'];

  /// 自己今日是否写了日记
  var isMyTodayWriteDiary = false.obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;

  /// 存储所有月份的日记数据 [key: "2025-01", value: 当月数据列表]
  var monthlyDiaryData = <String, List<CalendarBean>>{}.obs;

  /// 当前显示的月份键
  var currentMonthKey = "".obs;

  /// 正在加载的月份键
  var loadingMonths = <String>{}.obs;
}