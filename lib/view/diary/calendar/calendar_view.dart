import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../app.dart';
import '../../../bean/calendar_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../event/home_refresh_event.dart';
import '../../../route/Routes.dart';
import '../details/details_diary_view.dart';
import 'calendar_logic.dart';
import 'calendar_state.dart';

/// 日历
class CalendarPage extends StatelessWidget {
  CalendarPage({Key? key}) : super(key: key);

  final CalendarLogic logic = Get.put(CalendarLogic());
  final CalendarState state = Get.find<CalendarLogic>().state;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Stack(
          children: [
            // 响应式部分：背景颜色
            Obx(() => Container(
              padding:
              EdgeInsets.only(top: state.statusBarHeight.value + 44.h),
              color: state.seasonColor.value,
            )),

            // 响应式部分：季节图片
            Obx(() => Positioned(
                top: -20.h,
                child: Image.asset(state.seasonImage.value))),

            // PageView
            Obx(() => Container(
              padding: EdgeInsets.only(
                  top: state.statusBarHeight.value + 44.h + 32.h),
              child: SizedBox(
                height: state.pageHeight.value,
                child: PageView.builder(
                  key: const PageStorageKey<String>('calendar_pages'),
                  itemBuilder: (context, index) => _pageItem(index),
                  itemCount: state.pageCount.value,
                  controller: logic.pageController,
                  onPageChanged: (index) {
                    logic.updateMonthByIndex(index);
                  },
                ),
              ),
            )),

            // 顶部栏和年份
            _buildAppBar(),

            /*Positioned(
              top: 20.h,
              right: 60.w,
              child: Image.asset(
                'assets/images/calendar_mika_logo.webp',
                width: 123.w,
                height: 60.h,
              ),
            ),*/

            // 右下角添加按钮
            _buildAddButton(),
          ],
        ));
  }

  /// 右下角添加按钮
  Widget _buildAddButton() {
    return Obx(() {
      return Visibility(
        visible: state.isMyTodayWriteDiary.value,
        child: Positioned(
          bottom: 46.h,
          right: 36.w,
          child: GestureDetector(
            child: Image.asset('assets/images/season_add.png'),
            onTap: () {
              Get.toNamed(Routes.selectDiary);
            },
          ),
        ),
      );
    });
  }

  /// 标题栏
  Widget _buildAppBar() {
    return Obx(() => Container(
      padding: EdgeInsets.only(
        top: 46.h,
      ),
      child: Container(
        width: double.infinity,
        height: 46.h + 20.h,
        child: Stack(
          children: [
            Positioned(
              top: 20.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Container(
                      width: 100.w,
                      height: 44.h,
                      color: Colors.transparent,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 18, right: 18),
                      child: Image.asset(
                        'assets/images/back_img.webp',
                        width: 26.w,
                        height: 26.w,
                      ),
                    ),
                    onTap: () {
                      if (state.source.value == "remind") {
                        App.eventBus.fire(GreetCloseEvent());
                      }
                      Get.back();
                    },
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${state.month.value}月",
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w600,
                          color: ColorUtil.color_7C565B,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 2),
                        child: Text(
                          "/${state.year.value}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7C565B,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      )
                    ],
                  ),
                  GestureDetector(
                    child: Container(
                      width: 100.w,
                      height: 44.h,
                      color: Colors.transparent,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(left: 18, right: 18),
                      child: Image.asset(
                        'assets/images/calendar_right.png',
                      ),
                    ),
                    onTap: () {
                      final toDay = "${Jiffy.now().format(pattern: 'yyyy-MM-dd')} 00:00:00";
                      Get.offNamed(Routes.detailsDiary,
                          arguments: {
                            "diaryDate": toDay,
                            "source": state.source.value
                          });
                    },
                  )
                ],
              ),
            ),
            Positioned(
              left: 190.w,
              child: Image.asset(
                'assets/images/calendar_mika_logo.webp',
                width: 113.w,
                height: 50.h,
              ),
            )
          ],
        ),
      ),
    ));
  }

  /// 年份
  Widget _buildYear() {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 100.w,
        ),
        Text(
          "${state.year.value}年",
          style: TextStyle(
            fontSize: 14.sp,
            color: ColorUtil.color_7C565B,
            decoration: TextDecoration.none,
          ),
        ),
        Container(
          width: 100.w,
        )
      ],
    ));
  }

  /// 实际的ViewPager Item
  Widget _pageItem(int index) {
    // 根据索引计算对应的年月
    final startDate = DateTime(2025, 1);
    final date = DateTime(startDate.year, startDate.month + index);
    final year = date.year;
    final month = date.month;
    final daysInMonth = logic.getDaysInMonth(year, month);

    // 使用GetXController直接获取数据
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.only(left: 5, right: 5),
        padding: const EdgeInsets.only(top: 18, bottom: 18),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/calendar_viewpager_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            // 星期标题（非响应式）
            Container(
              margin: EdgeInsets.only(left: 14.w),
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: 7,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 0,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  return Text(
                    '周${state.weekDays[index]}',
                    style: TextStyle(
                        color: ColorUtil.color_846065, fontSize: 12.sp),
                  );
                },
              ),
            ),
            // 日期网格
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.only(left: 4.w, right: 4.w),
                  child: GetX<CalendarLogic>(
                    builder: (logic) {
                      final monthKey = logic.monthKey(year, month);
                      // 从CalendarLogic直接获取月份数据
                      final monthData = logic.state.monthlyDiaryData[monthKey] ?? [];
                      return _buildDayGrid(year, month, daysInMonth, monthData);
                    },
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 构建日期网格
  Widget _buildDayGrid(int year, int month, int daysInMonth, List<CalendarBean> monthData) {
    // 获取当前日期对象（只包含年月日）
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // 计算当月第一天的星期（1 = 周一，7 = 周日）
    final firstDayOfMonth = DateTime(year, month, 1);
    final firstDayWeekday = firstDayOfMonth.weekday;

    // 需要留空的天数（周一为0索引）
    final leadingEmptyDays = (firstDayWeekday - 1) % 7;

    // 总格子数（6行 * 7列）
    const totalCells = 42;

    return GridView.builder(
      shrinkWrap: true,
      itemCount: totalCells,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 0),
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 7,
        crossAxisSpacing: 0,
        childAspectRatio: 0.40,
      ),
      itemBuilder: (context, gridIndex) {
        // 如果是在当月第一天之前的格子，显示空白
        if (gridIndex < leadingEmptyDays) {
          return Container();
        }

        // 计算当前格子对应的日期（从1开始）
        final dayOfMonth = gridIndex - leadingEmptyDays + 1;

        // 如果超出当月天数，显示空白
        if (dayOfMonth > daysInMonth) {
          return Container();
        }

        // 获取当前格子的日记数据
        final dataIndex = dayOfMonth - 1;

        // 确保索引有效
        final item = (dataIndex < monthData.length)
            ? monthData[dataIndex]
            : CalendarBean(day: '$year-${month.toString().padLeft(2, '0')}-${dayOfMonth.toString().padLeft(2, '0')}');

        // 创建当前日期对象
        final cellDate = DateTime(year, month, dayOfMonth);

        // 检查日期是否是今天
        final isToday = cellDate.year == today.year &&
            cellDate.month == today.month &&
            cellDate.day == today.day;

        return _buildDayCell(item, cellDate, isToday);
      },
    );
  }

  /// 构建单个日期单元格
  Widget _buildDayCell(CalendarBean item, DateTime cellDate, bool isToday) {
    return Column(
      children: [
        Text(
          isToday ? '今' : '${cellDate.day}',
          style: TextStyle(
              color: isToday
                  ? ColorUtil.color_F6BD5C
                  : ColorUtil.color_846065,
              fontSize: 12.sp),
        ),
        // 只在今天及之前的日期显示图片
        if (cellDate.isBefore(DateTime.now()) || isToday) ...[
          SizedBox(height: 8.h),
          GestureDetector(
            child: Image.asset(
              item.otherMoodImg.isNotEmpty
                  ? item.otherMoodImg
                  : "assets/images/season_other_default.png",
              width: 38.w,
              height: 38.h,
              fit: BoxFit.cover,
            ),
            onTap: () {
              if (item.otherMoodImg.isNotEmpty &&
                  item.otherMoodImg != "assets/images/season_other_default.png") {
                Get.offNamed(Routes.detailsDiary,
                    arguments: {
                      "diaryDate": "${item.otherTime}",
                      "source": state.source.value
                    });
              }
            },
          ),
          SizedBox(height: 6.h),
          item.myMoodImg.isEmpty
              ? GestureDetector(
            child: Container(
              width: 40.w,
              height: 42.h,
              color: Colors.transparent,
            ),
            onTap: () {
              if (isToday) {
                Get.toNamed(Routes.selectDiary);
              }
            },
          )
              : GestureDetector(
            child: Image.asset(
              item.myMoodImg,
              width: 40.w,
              height: 42.h,
              fit: BoxFit.cover,
            ),
            onTap: () {
              if (item.myMoodImg !=
                  "assets/images/season_my_default.png") {
                Get.offNamed(Routes.detailsDiary,
                    arguments: {
                      "diaryDate": "${item.ownsTime}",
                      "source": state.source.value
                    });
              } else {
                if (isToday) {
                  Get.toNamed(Routes.selectDiary);
                }else{
                  String dateStr = item.ownsTime ?? "${item.day}";
                  Get.toNamed(Routes.selectDiary, arguments: {'date': dateStr});
                }
              }
            },
          )
        ]
      ],
    );
  }
}