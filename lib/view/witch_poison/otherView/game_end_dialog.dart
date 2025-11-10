import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

import '../../../utils/Analytics.dart';
///对方离开，强制退出游戏
class GameEndWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GameEndWidgetState();
  }
}

class GameEndWidgetState extends State<GameEndWidget> {
  var bgAlpha = 0.0;

  @override
  void initState() {
    super.initState();

    ssReportSSEEvent("witch_im", parameters: {"name": "中断弹窗"});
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
              spacing: 20.w,
              children: [
                Container(
                  width: 328.w,
                  height: 345.w,
                  padding:  EdgeInsets.only(top:40.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              assetPath("poison_stop_dialog_bg.webp")))),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 24.w,
                    children: [
                      Text("叮咚，游戏结束",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont)),
                      Text("一定是你太厉害了\n让ta落荒而逃了",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 16.sp,
                              height: 1.5,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontFamily: FontFamily.jcytFont))
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    print("关闭结束弹窗");
                    Get.back(result: true);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 109.w,
                    height: 41.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22.w),
                      color: const Color(0xff130717),
                    ),
                    child: Text("返回",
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
    ),);
  }
}
