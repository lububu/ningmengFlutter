import 'package:flutter/material.dart';

import '../bean/drawing_operation_bean.dart';

class DrawingPath extends CustomPainter {
  final List<DrawingOperationBean> operations;

  DrawingPath({required this.operations});

  @override
  void paint(Canvas canvas, Size size) {
    for (var operation in operations) {
      if (operation.isClear) {
        // 对于清空操作，不需要绘制任何内容
        continue;
      }

      final pathBean = operation.path;
      if (pathBean == null || pathBean.points.isEmpty) continue;

      final Paint paint = Paint()
        ..color = pathBean.color
        ..strokeCap = StrokeCap.round
        ..strokeWidth = double.parse(pathBean.strokeWidth.toString())
        ..style = PaintingStyle.stroke;

      final path = Path();
      path.moveTo(pathBean.points[0].dx, pathBean.points[0].dy);

      for (var i = 1; i < pathBean.points.length; i++) {
        path.lineTo(pathBean.points[i].dx, pathBean.points[i].dy);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}