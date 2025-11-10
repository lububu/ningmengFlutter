import 'package:flutter/cupertino.dart';

import '../whatTheDoodle/bean/animated_path.dart';


class PreviewPainter extends CustomPainter {
  final List<AnimatedPath> paths;

  PreviewPainter(this.paths);

  @override
  void paint(Canvas canvas, Size size) {
    for (final animatedPath in paths) {
      if (animatedPath.progress > 0.0) {
        final path = Path();
        var metrics = animatedPath.path.computeMetrics();

        for (var metric in metrics) {
          double start = 0.0;
          double end = metric.length * animatedPath.progress;

          // 处理闭合路径
          if (end > metric.length) end = metric.length;
          if (start < 0) start = 0.0;

          path.addPath(metric.extractPath(start, end), Offset.zero);
        }

        canvas.drawPath(path, animatedPath.paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
