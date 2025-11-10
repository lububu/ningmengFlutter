import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/utils/utils.dart';

class ActCreateDialog extends Dialog {
  String word;
  bool isActor;

  ActCreateDialog(this.word, this.isActor, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          LottieBuilder.asset(
            'assets/lottie/act_confirm/data.json',
            width: 310.w,
            height: 300.w,
            repeat: false,
          ),
          Container(
            margin: EdgeInsets.only(top: 127.w),
            child: Text(
              isActor ? (word.isEmpty ? "" : "\“${word}\”") : "",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  fontFamily: FontFamily.jcytFont,
                  decoration: TextDecoration.none),
            ),
          ),
          Positioned(
              bottom: 5.w,
              child: Container(
                padding: EdgeInsets.only(right: 5.w),
                child: Text(
                  isActor ? "开始表演" : "开始答题",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont,
                      decoration: TextDecoration.none),
                ),
              ))
        ],
      ),
    );
  }
}
