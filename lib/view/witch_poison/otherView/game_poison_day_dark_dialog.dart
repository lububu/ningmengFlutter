import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../core/audio/audio_player_util.dart';

class GamePoisonDayDarkDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GamePoisonDayDarkState();
  }
}

class GamePoisonDayDarkState extends State<GamePoisonDayDarkDialog> {
  var startAnimation = false;

  @override
  void initState() {
    super.initState();
    AudioPlayerUtil.play("audio/poison/poison_day_dark.mp3");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        startAnimation = true;
      });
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
        child: AspectRatio(
          aspectRatio: 0.5251,
          child: LottieBuilder.asset(
            "assets/lottie/poison_day_dark/data.json",
            animate: startAnimation,
            repeat: false,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
