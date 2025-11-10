import 'dart:math'; // 添加math库以使用pi常量

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/utils.dart';

import '../../../net/api.dart';
import '../main/logic.dart';

///首页蛋的状态
class MainEggWidget extends StatefulWidget {
  @override
  _MainEggWidgetPageState createState() => _MainEggWidgetPageState();
}

class _MainEggWidgetPageState extends State<MainEggWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;


  final count_key = "click_egg_count";
  @override
  void initState() {
    super.initState();
    final userManager =  Get.find<UserManager>();
    final meCount  = userManager.myExtraData[count_key] ?? 0;
    final otherCounnt = userManager.otherExtraData[count_key] ?? 0;
    if (meCount>=3 && otherCounnt>=3  && (userManager.user?.inHatch()??false)) {
      Api.post((client) {
        return client.hatch();
      }).then((v) {
        userManager.updateUserinfo();
      }).catchError((e) {
      });
    }
    _controller = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildPulseAnimation(AnimationController controler) {
    return AnimatedBuilder(
      animation: controler,
      builder: (context, child) {
        final value = controler.value;
        return Transform.rotate(
          angle: 2 * pi * value, // 将角度范围改为2 * pi，表示360度,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () {},
        child: Image.asset(assetPath("main_egg_light.png")),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        alignment: Alignment.center,
        children: [
          LottieBuilder.asset(
            "assets/lottie/fish/data.json",
            repeat: true,
          ),
          Align(
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _buildPulseAnimation(_controller),
                GestureDetector(
                  onTap: () {
                    Future.microtask((){
                      ssReportSSEEvent("mika_ck",parameters: {"state":"未破壳状态"});
                      Get.toNamed(Routes.eggPage);
                    });
                  },
                  child: LottieBuilder.asset(
                    width: 160,

                    "assets/lottie/mainEgg/data.json",
                    repeat: true,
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
