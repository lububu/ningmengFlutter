import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';

import '../main/logic.dart';

///创建一个state的widget
class BindSuccessPage extends StatefulWidget {
  @override
  _BindSuccessPageState createState() => _BindSuccessPageState();
}

class _BindSuccessPageState extends State<BindSuccessPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _controller2;
  late AnimationController _controller3;
  UserManager userManager = Get.find<UserManager>();
  Future? delayClose;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _controller2 = AnimationController(
      value: 0.33,
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _controller3 = AnimationController(
      value: 0.66,
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    delayClose = Future.delayed(const Duration(seconds: 3), (){
      print("关闭");
      // Get.back();
    });
  }

  @override
  void dispose() {
    delayClose?.ignore();
    _controller.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  Widget _buildPulseAnimation(AnimationController controler) {
    return AnimatedBuilder(
      animation: controler,
      builder: (context, child) {
        final value = controler.value;
        return Opacity(
          opacity: 1 - value,
          child: Transform.scale(
            scale: value * 1.5 + 0.5,
            child: child,
          ),
        );
      },
      child: Image.asset(assetPath("mach_result_circle_hart.png")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            assetPath("mach_success_bg.png"),
            repeat: ImageRepeat.repeat,
          ),
          Positioned(
              left: 0,
              right: 0,
              top: 269,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ///这儿要添加三个图片，三个图片做由小到大的动画，并且变大的过程中会渐渐看不到
                  _buildPulseAnimation(_controller),
                  // 第一个波纹
                  _buildPulseAnimation(_controller2),
                  // 第二个波纹
                  _buildPulseAnimation(_controller3),
                  // 第三个波纹
                  Image.asset(assetPath("mach_result_center_hart.png")),
                ],
              )),
          Positioned(
              top: 336,
              left: 0,
              right: 0,
              child: Align(
                alignment: Alignment.center,
                child: Image.asset(
                  assetPath("mach_success_lock_icon.png"),
                  fit: BoxFit.cover,
                ),
              )),
          Positioned(
              top: 314,
              left: 40.w,
              child: Column(
                spacing: 18,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CachedNetworkImage(
                          imageUrl: userManager.user?.head ?? "",
                          width: 64.w,
                          height: 64.w,
                          errorWidget: (context, error, stackTrace) {
                            return Image.asset(
                                width: 64.w,
                                height: 64.w,
                                userManager.user?.defaultHead() ??
                                    assetPath("default_head_1.webp"));
                          },
                        ),
                      ),
                      Image.asset(
                        assetPath("home_head_bg.png"),
                        width: 68,
                        height: 68,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                  Container(
                    width: 140.w,
                    alignment: Alignment.center,
                    child: Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      userManager.user?.name ?? "",
                      style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF54342F),
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              )),
          Positioned(
              top: 314,
              right: 40.w,
              child: Column(
                spacing: 18,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CachedNetworkImage(
                          imageUrl: userManager.user?.other_user?.head ?? "",
                          width: 64.w,
                          height: 64.w,
                          errorWidget: (context, error, stackTrace) {
                            return Image.asset(
                                width: 64.w,
                                height: 64.w,
                                userManager.user?.otherDefaultHead() ??
                                    assetPath("default_head_2.webp"));
                          },
                        ),
                      ),
                      Image.asset(
                        assetPath("home_head_bg.png"),
                        width: 68,
                        height: 68,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                  Container(
                    alignment: Alignment.center,
                    width: 140.w,
                    child: Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      userManager.user?.other_user?.name ?? "",
                      style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF54342F),
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              )),
          Positioned(
              top: 307,
              right: 74.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    assetPath("my_gm_img.webp"),
                    width: 25.w,
                    height: 25.w,
                    fit: BoxFit.fill,
                  ),
                  const Text(
                    "闺",
                    style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF7C565B),
                        fontWeight: FontWeight.w700),
                  )
                ],
              )),
          Positioned(
            top: 452,
            left: 0,
            right: 0,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: 182.w,
                    height: 54.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                assetPath("button_bg_yellow_183.png")))),
                    child: const Text(
                      "锁死！",
                      style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF7C565B),
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
