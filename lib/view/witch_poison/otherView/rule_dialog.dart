import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

class RuleWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return RuleWidgetState();
  }
}

class RuleWidgetState extends State<RuleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _rotationAnimation;
  late Animation<Offset> _offsetAnimation;
  var bgAlpha = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        duration: const Duration(milliseconds: 500), vsync: this);
    // 创建Y轴旋转动画
    _rotationAnimation = Tween<double>(
      begin: -90 * pi / 180,
      end: 0, // 360度旋转
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    // 创建位移动画（向上飞出）
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: const Offset(0, 0), // 向上飞出
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        bgAlpha = 1;
      });
      _performExitAnimation();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 执行飞出动画
  void _performExitAnimation() {
    _controller.forward().whenComplete(() {
      if (mounted) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: bgAlpha,
            duration: const Duration(milliseconds: 500),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                Get.back();
              },
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [
                      0.0,
                      0.25,
                      0.75,
                      1,
                    ],
                    colors: [
                      Color(0xde000000),
                      Color(0xde43344d),
                      Color(0xde523E65),
                      Color(0xde2E2534),
                      // Color(0xde634b77),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001) // 添加透视效果
                    ..translate(
                      _offsetAnimation.value.dx * 100.h,
                      _offsetAnimation.value.dy * 800.h,
                      -_offsetAnimation.value.dy * 800.h,
                    )
                    ..rotateY(_rotationAnimation.value),
                  alignment: FractionalOffset.center,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      width: 282.w,
                      height: 446.w,
                      alignment: Alignment.center,
                      child: Image.asset(
                        fit: BoxFit.fill,
                        assetPath("poison_rule_card.webp"),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
