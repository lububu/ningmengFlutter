import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

///纪念日 item widget
class CommemorateItemWidget extends StatelessWidget {
  final int style;
  final String bgImgPath;
  final String titleStr;
  final String startRichStr;
  final String centerRichStr;
  final String endRichStr;
  final String timeStr;

  CommemorateItemWidget({
    Key? key,
    required this.style,
    required this.bgImgPath,
    required this.titleStr,
    required this.startRichStr,
    required this.centerRichStr,
    required this.endRichStr,
    required this.timeStr,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case 0:
        return getWidgetStyle0();
      case 1:
        return getWidgetStyle1();
      case 2:
        return getWidgetStyle2();
      case 3:
        return getWidgetStyle3();
      case 4:
        return getWidgetStyle4();
      case 5:
        return getWidgetStyle5();
      default:
        return getWidgetStyle0();
    }
  }

  //获取widget 纪念日样式1
  Widget getWidgetStyle0() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 10.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //获取widget 纪念日样式2
  Widget getWidgetStyle1() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),

                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                // SizedBox(height: 75.h),
                Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                // const Expanded(child: SizedBox()),

                SizedBox(
                  height: 5.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //获取widget 纪念日样式3
  Widget getWidgetStyle2() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 70.h),
                Container(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 10.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //获取widget 纪念日样式4
  Widget getWidgetStyle3() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 41.h),
                Container(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 10.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

//获取widget 纪念日样式5
  Widget getWidgetStyle4() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 26.h,
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),
                // SizedBox(height: 18.h),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 20.w),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //获取widget 纪念日样式6
  Widget getWidgetStyle5() {
    return Container(
      child: Stack(
        children: [
          Container(
            //背景作为一张图
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(bgImgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                SizedBox(
                  height: 24.h,
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(
                    titleStr,
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xff845D5B),
                        fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(left: 20.w),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: startRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: centerRichStr,
                          style: TextStyle(
                              fontSize: 26.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: endRichStr,
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xff845D5B),
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 15.w),
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff845D5B),
                    ),
                  ),
                ),
                SizedBox(
                  height: 8.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
