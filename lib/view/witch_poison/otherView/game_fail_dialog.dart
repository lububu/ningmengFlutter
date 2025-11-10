import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

import '../../../utils/Analytics.dart';
import '../logic.dart';
import '../state.dart';

class GameFailDialog extends StatefulWidget {
  GameFailDialog({super.key});

  @override
  State<StatefulWidget> createState() {
    return GameFailWidgetState();
  }
}

class GameFailWidgetState extends State<GameFailDialog> {
  var bgAlpha = 0.0;
  var descWord = "";
  final WitchPoisonLogic logic = Get.put(WitchPoisonLogic());
  final WitchPoisonState state = Get.find<WitchPoisonLogic>().state;

  @override
  void initState() {
    super.initState();

    ssReportSSEEvent("witch_im", parameters: {"name": "结果弹窗"});
    final selectIndex = state.foodSelectIndex.lastOrNull ?? 0;
    final samePoison =
        (state.meSelectPoison.value == state.otherSelectPoison.value);
    if (samePoison) {
      ///两人选了同一个毒药
      setState(() {
        descWord = "你们的毒药居然一样！\n可惜你中招了，下次再战！";
      });
    } else if (state.meSelectPoison.value == selectIndex) {
      ///被自己的毒药毒死
      descWord = "回家吧孩子，被自己毒药毒死了？\n唉小丑竟是你自己";
    } else {
      descWord = "Oi你怎么上当了！\n不蒸馒头也不争气，接受惩罚吧";
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        bgAlpha = 1;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PopScope(
        child: Stack(
          children: [
            AnimatedOpacity(
              opacity: bgAlpha,
              duration: const Duration(milliseconds: 500),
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
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 20.w,
                children: [
                  Container(
                    width: 375.w,
                    height: 397.w,
                    alignment: Alignment.bottomCenter,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                assetPath("poison_fail_dialog_bg.webp")))),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 20.w,
                      children: [
                        Text("游戏失败",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 24.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont)),
                        Text(descWord,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16.sp,
                                height: 1.5,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.jcytFont)),
                        SizedBox(height: 40.w)
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back(result: true);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 111.w,
                      height: 44.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22.w),
                        color: const Color(0xff130717),
                      ),
                      child: Text("遗憾退场",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont)),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
