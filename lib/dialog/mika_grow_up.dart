import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../utils/utils.dart';
import '../view/utils/animation_widget.dart';

class MikaGrowUp extends Dialog {
  MikaGrowUp(this.lottie,{super.key});
  String lottie;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: IgnorePointer(
        child: Container(
          alignment: Alignment.center,
          child: Stack(
            children: [
              Align(
                child: AnimationWidget(
                    duration: const Duration(milliseconds: 5000),
                    (context, animation) {
                  return AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: math.pi * 2 * animation.value,
                          child: Image.asset(
                              width: 305.w,
                              height: 305.w,
                              fit: BoxFit.fill,
                              assetPath("main_egg_light.png")),
                        );
                      });
                }),
              ),
              Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(bottom: 257.w),
                child: AnimationWidget(
                    duration: const Duration(milliseconds: 1000),
                    start: 1,
                    revers: true,
                    end: 1.1, (context, animation) {
                  return AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: animation.value,
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            fit: BoxFit.fill,
                            assetPath("mika_grow_up.webp"),
                            width: 375.w,
                            height: 257.w,
                          ),
                        );
                      });
                }),
              ),
              Container(
                alignment: Alignment.center,
                child: LottieBuilder.asset(
                  width: 287 / 1.6,
                  height: 203 / 1.6,
                 lottie,
                  repeat: true,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
