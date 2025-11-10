import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/audio/audio_player_util.dart';
import 'package:mika/core/audio/bg_audio_player_util.dart';

/// 游戏开始我的轮次动画弹窗
class GamePoisonMyTurnDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GamePoisonMyTurnState();
  }
}

class GamePoisonMyTurnState extends State<GamePoisonMyTurnDialog> {

  @override
  void initState() {
    super.initState();
    AudioPlayerUtil.play("audio/poison/poison_shadow.mp3");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 4), () {
        Get.back();
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.only(bottom: 100.w),
        child: LottieBuilder.asset(
          width: 394.w,
          height: 394.w,
          "assets/lottie/poison_turn/data.json",
          animate: true,
          repeat: false,
          fit: BoxFit.fill,

        ),
      ),
    );
  }
}
