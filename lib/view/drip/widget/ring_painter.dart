import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mika/constant/ColorUtil.dart';

/// 圆环绘制
class RingPainter extends CustomPainter {
  final double ringWidth;
  final double ringRadius;

  const RingPainter({required this.ringWidth, required this.ringRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // 绘制圆环
    final ringPaint = Paint()
      ..color = ColorUtil.color_F9F7F5
      ..style = PaintingStyle.stroke
      ..strokeWidth = ringWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, ringRadius, ringPaint);

    // 绘制3点钟位置标记
    final markerPaint = Paint()
      ..color = Colors.blue[600]!
      ..style = PaintingStyle.fill;
    final startPoint = Offset(center.dx + ringRadius, center.dy);
    canvas.drawCircle(startPoint, 6, markerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}