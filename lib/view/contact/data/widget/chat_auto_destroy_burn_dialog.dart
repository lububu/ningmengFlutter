import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class AutoDestroyBurnDialog extends StatefulWidget {
  bool isOut = true;

  AutoDestroyBurnDialog({this.isOut = true});

  @override
  State<StatefulWidget> createState() {
    return AutoDestroyBurnState();
  }
}

///阅后即焚二次确认弹窗
class AutoDestroyBurnState extends State<AutoDestroyBurnDialog> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.back();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PopScope(
          canPop: false,
          child: Center(
            child: Column(
              spacing: 11.w,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LottieBuilder.asset(
                  width: 185.w,
                  height: 234.w,
                  "assets/lottie/chat_burn/data.json",
                  repeat: false,
                  animate: true,
                ),
                Text(
                  widget.isOut ? "清理中..." : "自动清理开启中",
                  style: TextStyle(
                    fontSize: 17.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                  ),
                )
              ],
            ),
          )),
    );
  }
}
