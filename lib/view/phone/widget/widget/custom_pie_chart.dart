import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:mika/core/utils/math_utils.dart';

class CustomPieChart extends StatefulWidget {
  final List<PieChartSectionData> sections;
  final double radius;
  final double strokeWidth;
  final bool showStroke;
  final Color strokeColor;
  final VoidCallback? onRefresh;
  final double iconDistanceFromCenter; // 图标距离中心的比率(0.0-1.0)

  const CustomPieChart({
    Key? key,
    required this.sections,
    this.radius = 100,
    this.strokeWidth = 2,
    this.showStroke = true,
    this.strokeColor = Colors.white,
    this.iconDistanceFromCenter = 0.9,
    this.onRefresh,
  }) : super(key: key);

  @override
  State<CustomPieChart> createState() => _CustomPieChartState();
}

class _CustomPieChartState extends State<CustomPieChart> {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(widget.radius * 2, widget.radius * 2),
      painter: _PieChartPainter(
        sections: widget.sections,
        radius: widget.radius,
        strokeWidth: widget.strokeWidth,
        showStroke: widget.showStroke,
        strokeColor: widget.strokeColor,
        iconDistanceFromCenter: widget.iconDistanceFromCenter,
      ),
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final List<PieChartSectionData> sections;
  final double radius;
  final double strokeWidth;
  final bool showStroke;
  final Color strokeColor;
  final double iconDistanceFromCenter;

  _PieChartPainter({
    required this.sections,
    required this.radius,
    required this.strokeWidth,
    required this.showStroke,
    required this.strokeColor,
    required this.iconDistanceFromCenter,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // 计算所有部分的总值，用于计算角度

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(pi / 2);
    for (var i = 0; i < sections.length; i++) {
      final section = sections[i];
      // 计算当前扇形的角度（弧度）
      final sweepAngle = section.value.radians;
      final halfAngle = sweepAngle / 2.0;
      canvas.rotate(halfAngle);
      // 绘制扇形
      _drawSection(canvas, const Offset(0, 0), -(halfAngle + pi / 2),
          sweepAngle, section, i, size);
      canvas.rotate(halfAngle);
    }
    canvas.restore();
  }

  void _drawSection(Canvas canvas, Offset center, double startAngle,
      double sweepAngle, PieChartSectionData section, int index, Size size) {
    // 创建扇形路径
    final path = Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
      )
      ..close();

    // 创建径向渐变
    final gradient = RadialGradient(
      colors: section.color,
      center: const Alignment(0.0, 0.0),
      // 修复：使用 Alignment 而不是 AlignmentDirectional
      radius: 0.4,
    );

    // 绘制扇形
    canvas.drawPath(
      path,
      Paint()
        ..shader = gradient.createShader(
          Rect.fromCircle(center: center, radius: radius),
        )
        ..style = PaintingStyle.fill,
    );

    // 计算图标位置（在扇形中心附近）
    // final iconPosition = Offset(0, -(size.height / 2) * iconDistanceFromCenter);

    // // 绘制图标
    // if (section.icon != null) {
    //   canvas.drawImageNine(
    //     section.icon!,
    //     Rect.fromCenter(
    //         center: iconPosition,
    //         width: section.icon!.width.toDouble(),
    //         height: section.icon!.height.toDouble()),
    //     Rect.fromCenter(
    //         center: iconPosition,
    //         width: section.iconSize,
    //         height: section.iconSize),
    //     Paint()..filterQuality = FilterQuality.high,
    //   );
    // } else if (section.iconWidget != null) {
    //   // 如果提供了Widget图标，我们只在文档中说明用法，实际绘制需要使用RenderRepaintBoundary
    // }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class PieChartSectionData {
  ///角度
  final double value;
  final List<Color> color;
  final ui.Image? icon;
  final Widget? iconWidget;
  final double iconSize;
  final dynamic extra;
  PieChartSectionData({
    required this.value,
    required this.color,
    this.icon,
    this.iconWidget,
    this.iconSize = 24,
    this.extra,
  }) : assert(icon != null || iconWidget != null,
            'Either icon or iconWidget must be provided');
}
