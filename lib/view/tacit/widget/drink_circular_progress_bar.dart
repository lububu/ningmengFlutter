import 'dart:math';

import 'package:flutter/material.dart';

/// 圆形进度条
class CircularProgressBar extends StatelessWidget {
  final double progress;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;

  const CircularProgressBar({
    Key? key,
    required this.progress,
    this.strokeWidth = 10.0,
    this.backgroundColor = Colors.grey,
    this.progressColor = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CircularProgressPainter(
        progress: progress,
        strokeWidth: strokeWidth,
        backgroundColor: backgroundColor,
        progressColor: progressColor,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;

  _CircularProgressPainter({
    required this.progress,
    required this.strokeWidth,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    var progressLast = progress;
    if (progress > 100) {
      progressLast = 100;
    }

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (min(size.width, size.height) - strokeWidth) / 2;

    // // 背景圆
    // final backgroundPaint = Paint()
    //   ..color = backgroundColor
    //   ..style = PaintingStyle.stroke
    //   ..strokeWidth = strokeWidth;

    // 进度圆
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // canvas.drawCircle(center, radius, backgroundPaint);

    if (progressLast > 0) {
      double arcAngle = 2 * pi * (progressLast / 100);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        arcAngle,
        false,
        progressPaint,
      );

      // 在最新进度位置添加一个白色的圆
      /*if (arcAngle > 0) {
        final currentPoint = Offset(
          center.dx + radius * cos(-pi / 2 + arcAngle),
          center.dy + radius * sin(-pi / 2 + arcAngle),
        );
        canvas.drawCircle(
            currentPoint, strokeWidth / 2, Paint()..color = Colors.white);
      }*/
    }
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        strokeWidth != oldDelegate.strokeWidth ||
        backgroundColor != oldDelegate.backgroundColor ||
        progressColor != oldDelegate.progressColor;
  }
}
