import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/utils/utils.dart';

import 'splash_logic.dart';
import 'splash_state.dart';

/// 欢迎页
class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final SplashLogic logic = Get.put(SplashLogic());
  final SplashState state = Get.find<SplashLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Align(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            color: Colors.white,
          ),
          Container(
            child: Obx(() => state.showLottie.value
                ? Lottie.asset(
                    "assets/lottie/splash/data.json",
                    width: double.infinity,
                    fit: BoxFit.fill,
                    repeat: false,
                    reverse: false,
                    onLoaded: (value) {},
                    onWarning: (w) {},
                  )
                : const SizedBox()),
          ),
          Obx(() => state.showLogo.value
              ? Positioned(
                  bottom: 0,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.1,
                    alignment: Alignment.center,
                    child: Image.asset(
                        width: 96.w, height: 28.w, assetPath("mika_logo.png")),
                  ),
                )
              : SizedBox()),
          _buildSkipAd()
        ],
      ),
    );
  }

  /// 跳过广告提示
  Widget _buildSkipAd() {
    return Obx(() {
      return  state.chanShowVipJump.value ?  AnimatedPositioned(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        right: state.isStartRemoveAd.value ? -200.w : 12.w,
        top: 24.w,
        child: Container(
          width: 200.w,
          height: 90.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/splash_tip.webp'),
              fit: BoxFit.fill, // 完全填充
            ),
          ),
          padding: EdgeInsets.only(bottom: 8.w, left: 65.w),
          alignment: Alignment.center,
          child: Text(
            '月卡用户已跳过开屏广告',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ) : SizedBox();
    });
  }
}
