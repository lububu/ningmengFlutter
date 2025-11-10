import 'dart:math';

import 'package:flutter/cupertino.dart';

class CircleRevealRoute extends PageRouteBuilder {
  final Widget child;
  final Offset center;
  final double buttonRadius;

  CircleRevealRoute({
    required this.child,
    required this.center,
    required this.buttonRadius,
  }) : super(
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // 计算最大半径覆盖整个屏幕
      final screenSize = MediaQuery.of(context).size;
      final maxRadius = calcMaxRadius(center, screenSize);

      return AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          // 创建圆形裁剪效果
          return ClipPath(
            clipper: CircleRevealClipper(
              center: center,
              radius: buttonRadius + (maxRadius - buttonRadius) * animation.value,
            ),
            child: Opacity(
              opacity: animation.value, // 渐显效果
              child: child,
            ),
          );
        },
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 600),
  );

  static double calcMaxRadius(Offset center, Size screenSize) {
    // 计算到屏幕四个角的距离，取最大值
    final double dx = max(center.dx, screenSize.width - center.dx);
    final double dy = max(center.dy, screenSize.height - center.dy);
    return sqrt(dx * dx + dy * dy);
  }

  @override
  bool get maintainState => false; // 不保留状态
}

class CircleRevealClipper extends CustomClipper<Path> {
  final Offset center;
  final double radius;

  CircleRevealClipper({required this.center, required this.radius});

  @override
  Path getClip(Size size) {
    return Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}