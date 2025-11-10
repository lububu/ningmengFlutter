import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/constant/ColorUtil.dart';

///我的页面， 首页item widget
class MineHomeitemwidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String iconImgPath;
  final String titleStr;
  final String desStr;
  final String arrowImgPath;

  // 构造函数
  MineHomeitemwidget({
    Key? key,
    required this.iconImgPath,
    required this.titleStr,
    required this.desStr,
    required this.arrowImgPath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 24),
      color: Colors.transparent,
      child: Row(
        spacing: 8.w,
        children: [
          // 使用传入的 iconImgPath 来加载图片
          Image.asset(
            iconImgPath,
            width: 20.w,
            height: 20.w,
          ),
          // 使用传入的 titleStr 显示标题
          Text(
            titleStr,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xff54342F),
            ),
          ),

          Expanded(child: Container()), // 占位

          // 使用传入的 desStr 显示描述内容
          Text(
            desStr,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xff675A52),
            ),
          ),
          // 使用传入的 arrowImgPath 来加载箭头图片
          Image.asset(
            arrowImgPath,
            width: 16.w,
            height: 16.h,
          ),
        ],
      ),
    );
  }
}

///我的页面， 头部里面 名字年龄星座的item视图
class MineHeadItemWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String titleStr;
  final String desStr;
  final bool isShowCopy;
  Function? copyFunc;

  // 构造函数
  MineHeadItemWidget({
    Key? key,
    required this.titleStr,
    required this.desStr,
    required this.isShowCopy,
    this.copyFunc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 6.h),
      child: Row(
        children: [
          Text(
            titleStr,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xff908585),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(0),
            padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
            width: 76.w,
            height: 20.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(0.0), // 圆角
              color: const Color(0xffF3A2CC).withAlpha(50),
              border: const Border(
                bottom: BorderSide(
                  color: Color(0xffF3A2CC), // 底部边框颜色
                  width: 1.0, // 底部边框宽度
                ),
              ),
            ),
            child: Text(
              desStr,
              style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff54342F)),
            ),
          ),
          const SizedBox(width: 4),
          isShowCopy
              ? GestureDetector(
                  child: Image.asset(
                    'assets/images/mine_copy_img.png',
                    width: 20.w,
                    height: 20.h,
                  ),
                  onTap: () {
                    copyFunc!();
                  },
                )
              : SizedBox(
                  width: 18.w,
                  height: 18.h,
                )
        ],
      ),
    );
  }
}

///我的页面， 头部里面 有闺蜜 名字年龄星座的item视图
class MineHeadItemTwoWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String titleStr;
  final String desStr;
  final bool isShowCopy;
  Color? bgColor;
  Color? lineColor;

  double? fontSize;
  FontWeight? fontweight;
  Color? textColor;
  MainAxisAlignment? mainAxisAlignment;

  double? width;
  double? maxWidth;

  Function? copyFunc;

  // 构造函数
  MineHeadItemTwoWidget({
    Key? key,
    required this.titleStr,
    required this.desStr,
    required this.isShowCopy,
    this.bgColor,
    this.lineColor,
    this.fontSize,
    this.fontweight,
    this.textColor,
    this.mainAxisAlignment,
    this.width,
    this.maxWidth,
    this.copyFunc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 6.h),
      child: Row(
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        children: [
          DashedBorderContainer(
            bgColor: bgColor ?? const Color(0xffF3A2CC).withAlpha(50),
            lineColor: lineColor ?? const Color(0xffF3A2CC),
            lineWidth: 1,
            dashWidth: 4,
            dashSpace: 1,
            child: Container(
              // constraints: BoxConstraints(
              //   maxWidth: maxWidth ?? double.infinity, // 限制最大宽度为 140
              // ),
              width: width,
              child: Row(
                children: [
                  const SizedBox(width: 3),
                  Text(
                    titleStr,
                    style: TextStyle(
                      fontSize: fontSize ?? 14.sp,
                      fontWeight: fontweight ?? FontWeight.w500,
                      color: const Color(0xff54342F),
                      decoration: TextDecoration.none,
                    ),
                  ),
                  Text(
                    desStr,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff54342F),
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(width: 3),
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          isShowCopy
              ? GestureDetector(
                  child: Image.asset(
                    'assets/images/mine_copy_img.png',
                    width: 20.w,
                    height: 20.h,
                  ),
                  onTap: () {
                    copyFunc!();
                  },
                )
              : SizedBox(
                  width: 18.w,
                  height: 18.h,
                )
        ],
      ),
    );
  }
}

//绘制虚线的 widget
class DashedBorderContainer extends StatelessWidget {
  final Color bgColor; // 背景色
  final Color lineColor; // 虚线颜色
  final double lineWidth; // 虚线宽度
  final int dashWidth; // 虚线段的长度
  final int dashSpace; // 虚线段之间的间隔
  final Widget child;

  DashedBorderContainer({
    Key? key,
    required this.bgColor,
    required this.lineColor,
    required this.lineWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor, // 背景色
        borderRadius: BorderRadius.circular(0), // 圆角
      ),
      child: CustomPaint(
        painter: DashedBorderPainter(
            lineColor: lineColor,
            lineWidth: lineWidth,
            dashWidth: dashWidth,
            dashSpace: dashSpace),
        child: child,
      ),
    );
  }
}

//绘制虚线的painter
class DashedBorderPainter extends CustomPainter {
  final Color lineColor; // 虚线颜色
  final double lineWidth; // 虚线宽度
  final int dashWidth; // 虚线段的长度
  final int dashSpace; // 虚线段之间的间隔

  DashedBorderPainter(
      {required this.lineColor,
      required this.lineWidth,
      required this.dashWidth,
      required this.dashSpace});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor // 虚线颜色
      ..strokeWidth = lineWidth // 边框宽度
      ..style = PaintingStyle.stroke;

    // 只绘制底部虚线
    _drawDashedLine(canvas, paint, size.width, size.height);
  }

  // 绘制虚线的函数
  void _drawDashedLine(
      Canvas canvas, Paint paint, double width, double height) {
    final path = Path();
    double distance = 0.0;
    while (distance < width) {
      path.moveTo(distance, height); // 底部边缘
      distance += dashWidth;
      if (distance < width) {
        path.lineTo(distance, height);
      }
      distance += dashSpace;
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // 只需绘制一次
  }
}

/// 个人信息 闺蜜信息Item
class MineInfoWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String iconImgPath;
  final String titleStr;
  final String valueStr;
  final String arrowImgPath;
  final bool isBottomLine;

  // 构造函数
  MineInfoWidget({
    Key? key,
    required this.iconImgPath,
    required this.titleStr,
    required this.valueStr,
    required this.arrowImgPath,
    required this.isBottomLine,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 24, bottom: 24),
          margin: const EdgeInsets.only(left: 12),
          color: Colors.transparent,
          child: Row(
            spacing: 8.w,
            children: [
              // 使用传入的 iconImgPath 来加载图片
              Image.asset(
                iconImgPath,
                width: 24.w,
                height: 24.w,
              ),
              // 使用传入的 titleStr 显示标题
              Text(
                titleStr,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: ColorUtil.color_845D5B,
                ),
              ),

              Expanded(child: Container()), // 占位

              // 使用传入的 arrowImgPath 来加载箭头图片
              Row(
                children: [
                  Text(
                    valueStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_675A52,
                    ),
                  ),
                  SizedBox(
                    width: 4.w,
                  ),
                  arrowImgPath.isNotEmpty ? Image.asset(
                    arrowImgPath,
                    width: 16.w,
                    height: 16.w,
                  ) : SizedBox(width: 2.w)
                ],
              ),
            ],
          ),
        ),
        Visibility(
          visible: isBottomLine,
          child: Image.asset(
            'assets/images/my_h.webp',
            width: 285.w,
            height: 1.h,
            fit: BoxFit.fill,
          ),
        )
      ],
    );
  }
}
