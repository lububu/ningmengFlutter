import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/view/main/other/egg/state.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/utils.dart';
import 'logic.dart';

///孵化界面
class EggPage extends StatefulWidget {
  @override
  _EggPageState createState() => _EggPageState();
}

class _EggPageState extends State<EggPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  final EggLogic logic = Get.put(EggLogic());
  final EggState state = Get.find<EggLogic>().state;
  StreamSubscription? _subscription;
  StreamSubscription? _subscription1;
  var inAnimation = false;
  UserManager userManager = Get.find<UserManager>();
  late Animation<double> _animation;
  var count = 0;

  @override
  void initState() {
    super.initState();
    count = (state.meClickCount.value + state.otherClickCount.value);
    _controller = AnimationController(
      value: state.meClickCount.value / 6,
      vsync: this,
      duration: const Duration(seconds: 6),
    );
    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller);
    _subscription = state.totalCount.listen((v) {
      doAnimation();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _subscription?.cancel();
    _subscription1?.cancel();
    super.dispose();
  }

  final animationIndex = [0.7 / 7, 1.5 / 7, 2.5 / 7, 3.5 / 7, 4 / 7, 1.0];

  doAnimation() {
    final cou = state.totalCount.value;
    if (count != cou) {
      final seconds = animationIndex[cou - 1];
      _controller.animateTo(seconds);
      count = cou;
    }
  }

  Widget _buildPulseAnimation() {
    return Container(
      child: GestureDetector(
        onTap: () {
          if (inAnimation) {
            return;
          }
          logic.clickEgg();
          inAnimation = true;
          Future.delayed(const Duration(milliseconds: 1000), () {
            inAnimation = false;
          });
        },
        child: LottieBuilder.asset(
          "assets/lottie/egg/data.json",
          width: 360,
          height: 360,
          controller: _animation,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtil.color_F9F7F5,
      body: Stack(
        fit: StackFit.expand,
        children: [
          LottieBuilder.asset(
            "assets/lottie/fish/data.json",
            repeat: true,
          ),
          Positioned(
              left: 17.w,
              top: 58.w,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(assetPath("appbar_back.png")),
              )),
          Positioned(
              left: 17.w,
              right: 17.w,
              top: 89.w,
              child: Obx(() => Stack(
                    children: [
                      Image.asset(
                        width: double.maxFinite,
                        assetPath("egg_page_top_content_bg.png"),
                        fit: BoxFit.fill,
                      ),
                      Positioned(
                        top: 18.w,
                        left: 21.w,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CachedNetworkImage(
                                imageUrl: userManager.user?.head ?? "",
                                width: 56.w,
                                height: 56.w,
                                errorWidget: (context, url, error) =>
                                    Image.asset(
                                        width: 56.w,
                                        height: 56.w,
                                        userManager.user?.defaultHead() ??
                                            assetPath("default_head_1.webp")),
                              ),
                            ),
                            Image.asset(
                              assetPath("home_head_bg.png"),
                              width: 61.w,
                              height: 61.w,
                              fit: BoxFit.fill,
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        top: 18.w,
                        right: 21.w,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CachedNetworkImage(
                                imageUrl:
                                    userManager.user?.other_user?.head ?? "",
                                width: 56.w,
                                height: 56.w,
                                errorWidget: (context, url, error) =>
                                    Image.asset(
                                        width: 56.w,
                                        height: 56.w,
                                        userManager.user?.otherDefaultHead() ??
                                            assetPath("default_head_2.webp")),
                              ),
                            ),
                            Image.asset(
                              assetPath("home_head_bg.png"),
                              width: 61.w,
                              height: 61.w,
                              fit: BoxFit.fill,
                            )
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          margin: EdgeInsets.only(top: 22.w),
                          child: Column(
                            spacing: 3.w,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text("破壳",
                                  style: TextStyle(
                                      color: ColorUtil.color_7C565B,
                                      fontSize: 11,
                                      fontFamily: FontFamily.jcytFont,
                                      fontWeight: FontWeight.w700)),
                              Image.asset(assetPath("egg_page_arrow.png"))
                            ],
                          ),
                        ),
                      ),
                      Obx(() => Positioned(
                          left: 95.w,
                          right: 95.w,
                          top: 46.w,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.meClickCount.value >= 1
                                      ? "egg_hart_yellow.png"
                                      : "egg_hart_gray.png")),
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.meClickCount.value >= 2
                                      ? "egg_hart_yellow.png"
                                      : "egg_hart_gray.png")),
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.meClickCount.value >= 3
                                      ? "egg_hart_yellow.png"
                                      : "egg_hart_gray.png")),
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.otherClickCount.value >= 3
                                      ? "egg_hart_pink.png"
                                      : "egg_hart_gray.png")),
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.otherClickCount.value >= 2
                                      ? "egg_hart_pink.png"
                                      : "egg_hart_gray.png")),
                              Image.asset(
                                  width: 22.w,
                                  height: 17.w,
                                  assetPath(state.otherClickCount.value >= 1
                                      ? "egg_hart_pink.png"
                                      : "egg_hart_gray.png")),
                            ],
                          )))
                    ],
                  ))),
          Align(
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  // padding: const EdgeInsets.only(bottom: 80),
                  child: _buildPulseAnimation(),
                ),
              ],
            ),
          ),
          Positioned(
              bottom: 34.w,
              left: 38.w,
              right: 16.w,
              child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 82, right: 28),
                height: 88.w,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(assetPath("egg_page_tip_bg.png")))),
                child: Obx(() => Text(
                      state.tipsWord.value,
                      style: const TextStyle(
                          fontSize: 12,
                          color: ColorUtil.color_7C565B,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700),
                    )),
              )),
          Positioned(
              left: 10,
              bottom: 31,
              child: GestureDetector(
                onTap: () {
                  // state.totalCount.value ++;
                },
                child: Image.asset(assetPath("egg_page_question.png")),
              )),
          Positioned(
              right: 1,
              bottom: 97,
              child: Image.asset(assetPath("egg_page_mika.png")))
        ],
      ),
    );
  }
}
