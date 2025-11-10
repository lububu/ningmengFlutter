import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../core/audio/audio_player_util.dart';

class GamePoisonDayLightDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GamePoisonDayLightState();
  }
}

class GamePoisonDayLightState extends State<GamePoisonDayLightDialog> {
  var bgAlpha = 0.0;

  @override
  void initState() {
    super.initState();
    AudioPlayerUtil.play("audio/poison/poison_day_light.mp3");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        bgAlpha = 1;
      });
      Future.delayed(const Duration(seconds: 2), () {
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
        child:  AspectRatio(
          aspectRatio: 0.5251,
          child: LottieBuilder.asset(
            "assets/lottie/poison_day_light/data.json",
            animate: true,
            repeat: false,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
