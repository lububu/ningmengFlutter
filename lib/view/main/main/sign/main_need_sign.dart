import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/user/user_center.dart';

import '../../../../utils/utils.dart';
import '../logic.dart';
import '../state.dart';

///签约
class MainNeedSign extends StatelessWidget {
  MainNeedSign({Key? key}) : super(key: key);
  final MainPageLogic logic = Get.find<MainPageLogic>();
  final MainPageState state = Get.find<MainPageLogic>().state;
  final UserManager userManager = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,
        children: [
          LottieBuilder.asset(
            "assets/lottie/fish/data.json",
            repeat: true,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: () {
                logic.showSignPage();
              },
              child: Container(
                child: _buildQiYue(),
                margin: EdgeInsets.only(bottom: 94.w),
              ),
            ),
          ),
          Positioned(
            top: 68,
            left: 19,
            child: Image.asset(
              assetPath("main_mika_icon.png"),
            ),
          ),
          Positioned(
            bottom: 94.w,
            right: 0,
            child: GestureDetector(
              onTap: () {
                logic.showSignPage();
              },
              child: Image.asset(
                assetPath("main_sign_icon.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildQiYue() {
    return Obx(() => Stack(
          children: [
            Image.asset(
              width: 375.w,
              height: 589.w,
              assetPath("sign_dialog_bg.webp"),
              fit: BoxFit.fill,
            ),
            Positioned(
                top: 203.w,
                left: 82.w,
                child: Container(
                  width: 95.w,
                  alignment: Alignment.center,
                  child: Text(
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    "${userManager.user?.name ?? ""}",
                    style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7D565B),
                        fontWeight: FontWeight.w700),
                  ),
                )),
            Positioned(
                top: 203.w,
                right: 68.w,
                child: Container(
                  width: 95.w,
                  alignment: Alignment.center,
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    "${userManager.user?.other_user?.name ?? ""}",
                    style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7D565B),
                        fontWeight: FontWeight.w700),
                  ),
                )),
            if (state.meIsSign.value)
              Positioned(
                  left: 137.w,
                  top: 204.w,
                  child: Image.asset(
                    assetPath("sign_tick_icon.png"),
                    fit: BoxFit.fitWidth,
                  )),
            if (state.otherIsSign.value)
              Positioned(
                  left: 290.w,
                  top: 204.w,
                  child: Image.asset(
                    assetPath("sign_tick_icon.png"),
                    fit: BoxFit.fitWidth,
                  )),
            Positioned(
                top: 480.w,
                right: 80.w,
                child: Obx(() => SizedBox(
                      width: 56.w,
                      height: 46.w,
                      child: Stack(
                        children: [
                          if (!state.meIsSign.value && !state.otherIsSign.value)
                            Image.asset(
                              width: 56.w,
                              height: 46.w,
                              assetPath("sign_gray_hart.png"),
                              fit: BoxFit.fitWidth,
                            ),
                          if (state.meIsSign.value)
                            Image.asset(
                              width: 28.w,
                              height: 46.w,
                              assetPath("sign_left.png"),
                              fit: BoxFit.fitWidth,
                            ),
                          if (state.otherIsSign.value)
                            Align(
                              alignment: Alignment.centerRight,
                              child: Image.asset(
                                width: 28.w,
                                height: 46.w,
                                assetPath("sign_right.png"),
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          GestureDetector(
                            onLongPress: () {
                              // logic.startSign();
                            },
                            child: SizedBox(
                              width: 56.w,
                              height: 46.w,
                            ),
                          )
                        ],
                      ),
                    )))
          ],
        ));
  }
}
