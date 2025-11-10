import 'dart:ui';

/// 绘制路径实体类
class DrawingPathModel {
  final List<Offset> points;
  final Color color;
  final double strokeWidth;

  DrawingPathModel({
    required this.points,
    required this.color,
    this.strokeWidth = 4.0,
  });
}