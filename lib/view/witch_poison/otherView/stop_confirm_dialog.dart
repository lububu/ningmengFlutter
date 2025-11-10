import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

import '../logic.dart';

class StopConfirmWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return StopConfirmWidgetState();
  }
}

class StopConfirmWidgetState extends State<StopConfirmWidget> {
  var bgAlpha = 0.0;

  @override
  void initState() {
    super.initState();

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
                  height: 345.w,
                  padding: EdgeInsets.only(top:50.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              assetPath("poison_stop_dialog_bg.webp")))),
                  child: Text("离开后会结束游戏哦，\n确定要离开吗？",
                      textAlign: TextAlign.center,
                      strutStyle: StrutStyle(height: 1.5),
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          height: 1.5,
                          fontFamily: FontFamily.jcytFont)),
                ),
                Row(
                  spacing: 27.w,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back(result: true);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 111.w,
                        height: 44.w,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    assetPath("poison_button_1.webp")))),
                        child: Text("确定离开",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0xff45384B),
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont)),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                          alignment: Alignment.center,
                          width: 111.w,
                          height: 44.w,
                          decoration: BoxDecoration(

                              image: DecorationImage(
                                  fit: BoxFit.fill,
                                  image: AssetImage(
                                      assetPath("poison_button_2.webp")))),
                          child: Text(
                            "留下继续",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont),
                          )),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    ),);
  }
}
