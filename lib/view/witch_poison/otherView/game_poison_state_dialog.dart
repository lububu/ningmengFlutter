import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../core/audio/audio_player_util.dart';

///中毒动画
class GamePoisonStateDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GamePoisonState();
  }
}

class GamePoisonState extends State<GamePoisonStateDialog> {
  var start = false;

  @override
  void initState() {
    super.initState();
    AudioPlayerUtil.play("audio/poison/poison_select_poison.mp3");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        start = true;
      });
      Future.delayed(const Duration(seconds: 3), () {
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
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: 1125 / 2436.0,
            child: LottieBuilder.asset(
              "assets/lottie/poison/data.json",
              animate: start,
              repeat: false,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
    );
  }
}
