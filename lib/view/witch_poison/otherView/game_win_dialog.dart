import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';

import '../../../utils/Analytics.dart';
import '../logic.dart';
import '../state.dart';

///游戏胜利弹窗
class GameWinDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GameWinDialogState();
  }
}

class GameWinDialogState extends State<GameWinDialog> {
  var bgAlpha = 0.0;

  final WitchPoisonState state = Get.find<WitchPoisonLogic>().state;
  var descWord = "";

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("witch_im", parameters: {"name": "结果弹窗"});
    final selectIndex = state.foodSelectIndex.lastOrNull ?? 0;
    final samePoison =( state.meSelectPoison.value == state.otherSelectPoison.value);
    if (samePoison) {
      ///两人选了同一个毒药
      setState(() {
        descWord = "默契十足啊，毒药都选得一样，\n不过你略胜一筹咯";
      });
    } else if (state.meSelectPoison.value == selectIndex) {
      descWord = "你是最强的最棒的~\n轻松拿下对方，good！";
    } else {
      ///被自己的毒药毒死
      descWord = "俺不中嘞怎么被自己的毒药毒死了？\n要怎么罚ta呢";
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
                    width: 328.w,
                    height: 386.w,
                    alignment: Alignment.bottomCenter,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                assetPath("poison_win_dialog_bg.webp")))),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 20.w,
                      children: [
                        Text("游戏胜利",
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
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.jcytFont)),
                        SizedBox(height: 26.w)
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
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
                      child: Text("意满离",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.white,
                              height: 1.5,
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
