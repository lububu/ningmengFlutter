import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/utils/animation_widget.dart';

///mika孵化成功
class MikaBorn extends Dialog {
  MikaBorn({super.key});

  String lottie = "assets/lottie/baby/babyEnd/data.json";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
              repeat: ImageRepeat.repeat, assetPath("mach_success_bg.png")),
          Center(
            child: UnconstrainedBox(
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 300.w),
                    child: Image.asset(
                        width: 284.w,
                        height: 100.w,
                        fit: BoxFit.fill,
                        assetPath("baby_page_grass_icon.webp")),
                  ),
                  Container(
                    width: 305.w,
                    height: 305.w,
                    margin: EdgeInsets.only(top: 160.w),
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
                    margin: EdgeInsets.only(top: 233.w),
                    alignment: Alignment.center,
                    child: LottieBuilder.asset(
                      width: 287 / 1.6,
                      height: 203 / 1.6,
                      lottie,
                      repeat: true,
                    ),
                  ),
                  Container(
                    width: 284.w,
                    height: 68.w,
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(bottom: 5.w),
                    margin: EdgeInsets.only(top: 442.w),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image:
                                AssetImage(assetPath("button_bg_long.webp")))),
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Text(
                        "${globalStoreData.mUserInfoState.rxUser.value?.mika?.name ?? "Mika"}长大啦~",
                        style: TextStyle(
                            fontSize: 23.sp,
                            color: const Color(0xFF7C565B),
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Positioned(
              left: 10.w,
              top: 10.w + MediaQuery.of(context).padding.top,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  child: Image.asset(
                      width: 26.w, height: 26.w, assetPath("appbar_back.png")),
                ),
              ))
        ],
      ),
    );
  }
}
