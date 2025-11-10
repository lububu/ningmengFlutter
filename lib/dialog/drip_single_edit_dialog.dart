import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

class DripSingleEditDialog extends Dialog {
  const DripSingleEditDialog({required this.onResult, super.key});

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
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: GestureDetector(
            onTap: () => onResult(0),
            child: Container(
              //设置最低高度
              constraints: BoxConstraints(
                minHeight: 90.h,
              ),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/login_phone_dialog_bg.png"),
                  // centerSlice: Rect.fromLTRB(30, 20, 31, 40),
                  fit: BoxFit.fill,
                ),
              ),
              child: Center(
                child: Text(
                  '编辑',
                  style: TextStyle(
                    color: ColorUtil.color_7C565B,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              height: 56.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/images/jc_not.webp'),
                    // centerSlice: Rect.fromLTRB(30, 20, 31, 40),
                    fit: BoxFit.fill),
              ),
              child: Center(
                child: Text(
                  '取消',
                  style: TextStyle(
                    color: ColorUtil.color_7C565B,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 45.h),
      ],
    );
  }
}
