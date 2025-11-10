import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/dialog/drip_edit_dialog.dart';

class DripPhotoEditDialog extends Dialog {
  const DripPhotoEditDialog({required this.onResult, super.key});

  final Function(int) onResult;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.only(right: 250.w),
          child: Image.asset('assets/images/commemorate_dialog_egg_img.png'),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/login_phone_dialog_bg.png"),
                centerSlice: Rect.fromLTRB(30, 45, 31, 46),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () => {
                    onResult(0),
                  },
                  child: Text(
                    '删除',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 51.w),
                  child: CustomPaint(
                    size: Size(double.infinity, 1.5.h),
                    painter: DashedLinePainter(color: ColorUtil.color_D6D6D6),
                  ),
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () => {
                    onResult(1),
                  },
                  child: Text(
                    '编辑时间',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 51.w),
                  child: CustomPaint(
                    size: Size(double.infinity, 1.5.h),
                    painter: DashedLinePainter(color: ColorUtil.color_D6D6D6),
                  ),
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () => {
                    onResult(2),
                  },
                  child: Text(
                    '编辑随笔',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 51.w),
                  child: CustomPaint(
                    size: Size(double.infinity, 1.5.h),
                    painter: DashedLinePainter(color: ColorUtil.color_D6D6D6),
                  ),
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () => {
                    onResult(3),
                  },
                  child: Text(
                    '下载',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                height: 56.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/images/jc_not.webp'),
                      centerSlice: Rect.fromLTRB(30, 20, 31, 40),
                      fit: BoxFit.fill),
                ),
                child: Center(
                  child: Text(
                    '取消',
                    style: TextStyle(
                      color: ColorUtil.color_54342F,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )),
        ),
        SizedBox(height: 45.h),
      ],
    );
  }
}
