import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

class DripEditDialog extends Dialog {
  bool? isShowTop;
  DripEditDialog({required this.onResult, this.isShowTop, super.key});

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
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/login_phone_dialog_bg.png"),
                centerSlice: Rect.fromLTRB(150, 50, 200, 70),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                Visibility(
                  visible: isShowTop ?? true,
                  child: SizedBox(height: 20.h),
                ),
                Visibility(
                  visible: isShowTop ?? true,
                  child: GestureDetector(
                    onTap: () => onResult(0),
                    child: Text(
                      '置顶',
                      style: TextStyle(
                        color: ColorUtil.color_7C565B,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: isShowTop ?? true,
                  child: SizedBox(height: 20.h),
                ),
                Visibility(
                  visible: isShowTop ?? true,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 51.w),
                    child: CustomPaint(
                      size: Size(double.infinity, 1.5.h),
                      painter: DashedLinePainter(color: ColorUtil.color_D6D6D6),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () => onResult(1),
                  child: Text(
                    '编辑',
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
                  onTap: () => onResult(2),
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
                    // centerSlice: Rect.fromLTRB(150, 50, 200, 70),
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

class DashedLinePainter extends CustomPainter {
  final Color color;

  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.height
      ..style = PaintingStyle.stroke;

    const dashWidth = 5.0;
    const dashSpace = 3.0;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
