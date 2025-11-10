import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../app.dart';
import '../../../bean/calendar_bean.dart';
import '../../../bean/mood_bean.dart';
import '../../../bean/user_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/utils/date_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import 'calendar_state.dart';

class CalendarLogic extends GetxController {
  final CalendarState state = CalendarState();
  late PageController pageController;
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("diary_list_im", parameters: {"page_name": "日历页"});

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.pageHeight.value = 690.h;
    state.source.value = (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";

    // 初始化当前月份
    final now = DateTime.now();
    state.month.value = now.month;
    state.year.value = now.year;
    state.currentMonthKey.value = monthKey(now.year, now.month);

    // 事件订阅
    state.subscription = App.eventBus.on<RefreshDiaryEvent>().listen((event) {
      // 重新加载当前月份数据
      if(event.year != 0 && event.month != 0){
        _doHttpDiaryMoods(event.year, event.month);
      }else{
        _doHttpDiaryMoods(state.year.value, state.month.value);
      }
    });

    _calculateMonthsDifference();
    _initSeasonData();

    // 立即加载初始月份数据
    ensureMonthData(state.year.value, state.month.value);

    // 预加载初始月份数据
    _preloadAdjacentMonths(state.year.value, state.month.value);
  }

  @override
  void onReady() {
    // 在onReady中更新状态确保不在build阶段
    state.monthlyDiaryData.refresh();
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
    state.subscription.cancel();
  }

  /// 获取月份的唯一键
  String monthKey(int year, int month) {
    return "$year-${month.toString().padLeft(2, '0')}";
  }

  /// 根据索引更新月份
  void updateMonthByIndex(int index) {
    // 只能查看2025年1月后的日记
    final startDate = DateTime(2025, 1);
    final newDate = DateTime(startDate.year, startDate.month + index);
    state.month.value = newDate.month;
    state.year.value = newDate.year;

    // 更新当前月份键
    state.currentMonthKey.value = monthKey(newDate.year, newDate.month);

    // 确保数据加载
    ensureMonthData(newDate.year, newDate.month);

    // 预加载相邻月份
    _preloadAdjacentMonths(newDate.year, newDate.month);

    // 更新季节主题
    _updateSeasonData();

    // 更新按钮状态
    final now = DateTime.now();
    if (newDate.year == now.year && newDate.month == now.month) {
      // 如果是当前月份，检查日记状态
      final key = monthKey(newDate.year, newDate.month);
      if (state.monthlyDiaryData.containsKey(key)) {
        _updateWriteDiaryState(newDate.year, newDate.month, state.monthlyDiaryData[key]!);
      }
    } else {
      // 非当前月隐藏add按钮
      //state.isMyTodayWriteDiary.value = false;
    }
  }

  /// 更新季节数据
  void _updateSeasonData() {
    final month = state.month.value;
    if (month >= 3 && month <= 5) {
      // 春
      state.seasonColor.value = ColorUtil.color_ECF4E2;
      state.seasonImage.value = "assets/images/season_spring_img.png";
    } else if (month >= 6 && month <= 8) {
      // 夏
      state.seasonColor.value = ColorUtil.color_E2F3F8;
      state.seasonImage.value = "assets/images/season_summer_img.png";
    } else if (month >= 9 && month <= 11) {
      // 秋
      state.seasonColor.value = ColorUtil.color_FFEECE;
      state.seasonImage.value = "assets/images/season_autumn_img.png";
    } else {
      // 冬
      state.seasonColor.value = ColorUtil.color_FEF4FF;
      state.seasonImage.value = "assets/images/season_winter_img.png";
    }
  }

  /// 获取指定月份的天数
  int getDaysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// 计算月份差异，初始化ViewPager页数
  void _calculateMonthsDifference() {
    // 起始月份
    final startDate = DateTime(2025, 1);
    // 当前日期
    final now = DateTime.now();
    // 计算总月份数（包含起始月份）
    state.pageCount.value =
        (now.year - startDate.year) * 12 + (now.month - startDate.month) + 1;
    pageController = PageController(
        viewportFraction: 0.92, initialPage: state.pageCount.value - 1);
  }

  /// 初始化季节数据
  void _initSeasonData() {
    _updateSeasonData();
  }

  /// 确保月份数据已加载
  void ensureMonthData(int year, int month) {
    final key = monthKey(year, month);

    // 如果数据已存在，跳过
    if (state.monthlyDiaryData.containsKey(key)) {
      // 但如果是当前月份，需要刷新日记状态
      if (year == DateTime.now().year && month == DateTime.now().month) {
        _updateWriteDiaryState(year, month, state.monthlyDiaryData[key]!);
      }
      return;
    }

    // 初始化空数据占位
    final days = getDaysInMonth(year, month);
    final monthData = List.generate(days, (i)
    => CalendarBean(day: "$year-${month.toString().padLeft(2, '0')}-${(i+1).toString().padLeft(2, '0')}")
    );

    state.monthlyDiaryData[key] = monthData;
    state.monthlyDiaryData.refresh();

    // 发起网络请求
    _doHttpDiaryMoods(year, month);
  }

  /// 预加载相邻月份
  void _preloadAdjacentMonths(int year, int month) {
    // 上个月
    DateTime prevMonth;
    if (month == 1) {
      prevMonth = DateTime(year - 1, 12);
    } else {
      prevMonth = DateTime(year, month - 1);
    }
    ensureMonthData(prevMonth.year, prevMonth.month);

    // 下个月
    DateTime nextMonth;
    if (month == 12) {
      nextMonth = DateTime(year + 1, 1);
    } else {
      nextMonth = DateTime(year, month + 1);
    }
    ensureMonthData(nextMonth.year, nextMonth.month);
  }

  /// 获取日记心情列表
  void _doHttpDiaryMoods(int year, int month) async {
    final days = getDaysInMonth(year, month);
    final key = monthKey(year, month);
    var startTime =
        '$year-${month.toString().padLeft(2, '0')}-01 00:00:00';
    var endTime =
        '$year-${month.toString().padLeft(2, '0')}-${days.toString().padLeft(2, '0')} 23:59:59';

    // 自己日记
    List<MoodBean> owns = [];
    // 对方日记
    List<MoodBean> others = [];

    try {
      final result = await Api.post((client) {
        return client.listDiaryMood(startTime, endTime);
      });

      if (result != null) {
        result.items.forEach((value) {
          DateTime parsedDate = DateTime.parse(value.time);
          if (value.userCode == userCenter.user?.code) {
            owns.add(MoodBean(value.mood, parsedDate.weekday, value.time));
          } else {
            others.add(MoodBean(value.mood, parsedDate.weekday, value.time));
          }
        });

        // 更新当前月份数据
        _updateMonthData(year, month, days, owns, others);
      }
    } catch (e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    }
  }

  /// 更新指定月份的数据
  void _updateMonthData(int year, int month, int days, List<MoodBean> owns, List<MoodBean> others) {
    final key = monthKey(year, month);

    // 创建当月数据
    var monthData = List<CalendarBean>.generate(days, (i)
    => CalendarBean(day: "$year-${month.toString().padLeft(2, '0')}-${(i+1).toString().padLeft(2, '0')}")
    );

    // 处理自己的日记
    for (var ownItem in owns) {
      final dateStr = ownItem.time.substring(0, 10);
      final dateParts = dateStr.split('-');
      if (dateParts.length == 3) {
        final monthDay = int.tryParse(dateParts[1]) ?? 0;
        final day = int.tryParse(dateParts[2]) ?? 0;

        // 确保月份匹配且日期有效
        if (monthDay == month && day > 0 && day <= days) {
          monthData[day - 1].myMoodImg = _getMyMoodImg(ownItem.moodStr);
          monthData[day - 1].ownsTime = ownItem.time;
        }
      }
    }

    // 处理对方的日记
    for (var otherItem in others) {
      final dateStr = otherItem.time.substring(0, 10);
      final dateParts = dateStr.split('-');
      if (dateParts.length == 3) {
        final monthDay = int.tryParse(dateParts[1]) ?? 0;
        final day = int.tryParse(dateParts[2]) ?? 0;

        // 确保月份匹配且日期有效
        if (monthDay == month && day > 0 && day <= days) {
          monthData[day - 1].otherMoodImg = _getOtherMoodImg(otherItem.moodStr);
          monthData[day - 1].otherTime = otherItem.time;
        }
      }
    }

    // 更新状态
    state.monthlyDiaryData[key] = monthData;
    state.monthlyDiaryData.refresh();

    // 更新按钮状态
    _updateWriteDiaryState(year, month, monthData);
  }

  /// 更新日记状态
  void _updateWriteDiaryState(int year, int month, List<CalendarBean> monthData) {
    // 当前日期
    final now = DateTime.now();
    final currentDateStr = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    // 检查是否当前月份
    if (now.year == year && now.month == month) {
      // 初始假设没有写日记
      bool hasWrittenToday = false;

      // 检查今天的日记是否已写
      final todayDay = now.day;
      if (todayDay <= monthData.length) {
        final todayItem = monthData[todayDay - 1];
        // 如果今天的日记有设置有效图片
        if (todayItem.myMoodImg.isNotEmpty &&
            todayItem.myMoodImg != "assets/images/season_my_default.png") {
          hasWrittenToday = true;
        }
      }

      // 更新按钮状态
      state.isMyTodayWriteDiary.value = !hasWrittenToday;
    }
  }

  /// 得到自己心情图片
  String _getMyMoodImg(String moodStr) {
    var moodImg = '';
    switch (moodStr) {
      case "烦躁":
        moodImg = 'assets/images/home_riji_img1.png';
        break;
      case "难过":
        moodImg = 'assets/images/home_riji_img2.png';
        break;
      case "平静":
        moodImg = 'assets/images/home_riji_img3.png';
        break;
      case "开心":
        moodImg = 'assets/images/home_riji_img4.png';
        break;
      case "幸福":
        moodImg = 'assets/images/home_riji_img5.png';
        break;
      case "疲倦":
        moodImg = 'assets/images/home_riji_img6.png';
        break;
      case "兴奋":
        moodImg = 'assets/images/home_riji_img7.png';
        break;
      default:
        moodImg = 'assets/images/season_my_default.png';
    }
    return moodImg;
  }

  /// 得到对方心情图片
  String _getOtherMoodImg(String moodStr) {
    var moodImg = '';
    switch (moodStr) {
      case "烦躁":
        moodImg = 'assets/images/home_riji_d_3.png';
        break;
      case "难过":
        moodImg = 'assets/images/home_riji_d_2.png';
        break;
      case "平静":
        moodImg = 'assets/images/home_riji_d_5.png';
        break;
      case "开心":
        moodImg = 'assets/images/home_riji_d_7.png';
        break;
      case "幸福":
        moodImg = 'assets/images/home_riji_d_1.png';
        break;
      case "疲倦":
        moodImg = 'assets/images/home_riji_d_4.png';
        break;
      case "兴奋":
        moodImg = 'assets/images/home_riji_d_6.png';
        break;
      default:
        moodImg = 'assets/images/season_other_default.png';
    }
    return moodImg;
  }
}