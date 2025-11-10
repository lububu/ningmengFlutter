import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../constant/ColorUtil.dart';

/// 选择年月日弹窗
class InformationDateBottom extends StatefulWidget {
  ///是否可以选择未来时间
  bool isFuture;

  /// 传进来的默认年
  String defaultSelectYear;

  /// 传进来的默认月
  String defaultSelectMonth;

  /// 传进来的默认日
  String defaultSelectDay;

  Function onCancel;
  Function onConfirm;

  InformationDateBottom(
      {this.isFuture = false,
      required this.defaultSelectYear,
      required this.defaultSelectMonth,
      required this.defaultSelectDay,
      required this.onCancel,
      required this.onConfirm,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InformationDateBottom();
  }
}

class _InformationDateBottom extends State<InformationDateBottom> {
  DateTime now = DateTime.now();
  List<String> years = [];
  List<String> months = [];
  List<String> days = [];

  var selectYear = '';
  var selectMonth = '';
  var selectDay = '';

  var selectYearIndex = 88;
  var selectMonthIndex = 0;
  var selectDayIndex = 0;

  @override
  void initState() {
    super.initState();
    selectYear = widget.defaultSelectYear;
    selectMonth = widget.defaultSelectMonth;
    selectDay = widget.defaultSelectDay;

    returnYearItems();
    returnMonthItems();
    returnDayItems();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 28, right: 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                child: Image.asset(
                  'assets/images/idb_img2.png',
                ),
                onTap: () {
                  Get.back();
                  widget.onCancel();
                },
              ),
              GestureDetector(
                child: Image.asset(
                  'assets/images/idb_img3.png',
                ),
                onTap: () {
                  dateCompare();
                },
              )
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 54.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/idb_img1.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 40),
              padding: const EdgeInsets.only(bottom: 40),
              child: Stack(
                children: [
                  SizedBox(
                    height: 190.h,
                    child: CupertinoPicker(
                      itemExtent: 50.h,
                      selectionOverlay: Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(left: 24, right: 24),
                        /*decoration: BoxDecoration(
                                color: ColorUtil.color_F3A2CC,
                                borderRadius:
                                const BorderRadius.all(Radius.circular(16)),
                                border: Border.all(
                                  color: ColorUtil.color_54342F,
                                  width: 1.w,
                                ),
                              )*/
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/idb_img4.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      onSelectedItemChanged: (int index) {},
                      children: const [],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 190.h,
                          child: CupertinoPicker(
                            looping: false, // 控制选项是否可以循环
                            itemExtent: 50.h, // 子项高度
                            useMagnifier: true, // 是否使用放大镜效果
                            magnification: 1.2, // 放大倍数
                            diameterRatio: 1.05, // 滚动柱曲率
                            // 设置选中项的背景样式
                            selectionOverlay: Container(
                              padding: const EdgeInsets.all(12),
                              margin:
                                  const EdgeInsets.only(left: 24, right: 24),
                            ),
                            // 控制器，可以通过此属性来设置初始选中的项
                            scrollController: FixedExtentScrollController(
                                initialItem: selectYearIndex),
                            onSelectedItemChanged: (int index) {
                              print('当前选中的年为：${years[index]}');
                              selectYear = years[index];
                            },
                            children: returnYearItems(),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 190.h,
                          child: CupertinoPicker(
                            looping: false, // 控制选项是否可以循环
                            itemExtent: 50.h, // 子项高度
                            useMagnifier: true, // 是否使用放大镜效果
                            magnification: 1.2, // 放大倍数
                            diameterRatio: 1.05, // 滚动柱曲率
                            // 设置选中项的背景样式
                            selectionOverlay: Container(
                              padding: const EdgeInsets.all(12),
                              margin:
                                  const EdgeInsets.only(left: 24, right: 24),
                            ),
                            // 控制器，可以通过此属性来设置初始选中的项
                            scrollController: FixedExtentScrollController(
                                initialItem: selectMonthIndex),
                            onSelectedItemChanged: (int index) {
                              print('当前选中的月为：${months[index]}');
                              selectMonth = months[index];
                              setState(() {
                                returnDayItems();
                              });
                            },
                            children: returnMonthItems(),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 190.h,
                          child: CupertinoPicker(
                            looping: false, // 控制选项是否可以循环
                            itemExtent: 50.h, // 子项高度
                            useMagnifier: true, // 是否使用放大镜效果
                            magnification: 1.2, // 放大倍数
                            diameterRatio: 1.05, // 滚动柱曲率
                            // 设置选中项的背景样式
                            selectionOverlay: Container(
                              padding: const EdgeInsets.all(12),
                              margin:
                                  const EdgeInsets.only(left: 24, right: 24),
                            ),
                            // 控制器，可以通过此属性来设置初始选中的项
                            scrollController: FixedExtentScrollController(
                                initialItem: selectDayIndex),
                            onSelectedItemChanged: (int index) {
                              print('当前选中的天为：${days[index]}');
                              selectDay = days[index];
                            },
                            children: returnDayItems(),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        )
      ],
    );
  }

  List<Widget> returnYearItems() {
    int defaultYear = 1919;
    int year = widget.isFuture ? 2035 : now.year;
    int difference = year - 1920;
    List<Widget> items = [];

    for (var i = 0; i <= difference; i++) {
      defaultYear += 1;
      years.add('$defaultYear');
      items.add(
        Center(
          child: Text(
            '$defaultYear',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: ColorUtil.color_54342F,
              decoration: TextDecoration.none,
              fontFamily: 'jcytFont',
            ),
          ),
        ),
      );
    }

    selectYearIndex = years.indexWhere((v) => v == selectYear);

    return items;
  }

  List<Widget> returnMonthItems() {
    int defaultMonth = 0;
    List<Widget> items = [];

    for (var i = 0; i < 12; i++) {
      defaultMonth += 1;
      months.add('$defaultMonth'.padLeft(2, '0'));
      items.add(
        Center(
          child: Text(
            '$defaultMonth'.padLeft(2, '0'),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: ColorUtil.color_54342F,
              decoration: TextDecoration.none,
              fontFamily: 'jcytFont',
            ),
          ),
        ),
      );
    }

    selectMonthIndex = months.indexWhere((v) => v == selectMonth);

    return items;
  }

  List<Widget> returnDayItems() {
    int defaultDay = 0;
    List<Widget> items = [];

    for (var i = 0;
        i < getDaysInMonth(int.parse(selectYear), int.parse(selectMonth));
        i++) {
      defaultDay += 1;
      days.add('$defaultDay'.padLeft(2, '0'));
      items.add(
        Center(
          child: Text(
            '$defaultDay'.padLeft(2, '0'),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: ColorUtil.color_54342F,
              decoration: TextDecoration.none,
              fontFamily: 'jcytFont',
            ),
          ),
        ),
      );
    }

    selectDayIndex = days.indexWhere((v) => v == selectDay);

    return items;
  }

  /// 根据年份和月份计算天
  int getDaysInMonth(int year, int month) {
    final DateTime startDate = new DateTime(year, month, 1);
    final DateTime endDate = month == 12
        ? new DateTime(year + 1, 1, 1)
        : new DateTime(year, month + 1, 1);
    return endDate.difference(startDate).inDays;
  }

  /// 判断时间是否在今天之后
  void dateCompare() {
    var today = DateTime.now();
    DateTime date = DateTime.parse(
        "$selectYear-${selectMonth.padLeft(2, '0')}-${selectDay.padLeft(2, '0')} ${today.hour.toString().padLeft(2, '0')}:${today.minute.toString().padLeft(2, '0')}:${today.second.toString().padLeft(2, '0')}");
    print("转换的时间${date.toString()}");
    if (today.isBefore(date) && !widget.isFuture) {
      MyToastUtil.showFormalToast('不能改成未来的时间呦');
    } else {
      Get.back();
      widget.onConfirm(date.toString().substring(0, 10));
    }
  }
}
