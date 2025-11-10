import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/utils/utils.dart';

import '../../../dialog/home_matched_bottom.dart';

///首页未绑定闺蜜的状态
class MainMachDialog extends StatelessWidget {
  const MainMachDialog({Key? key}) : super(key: key);

  _showInvite() {
    Get.back();
    Get.bottomSheet(
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 300),
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: false,
      const HomeMatchedBottom(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        alignment: Alignment.center,
        children: [
          LottieBuilder.asset(
            "assets/lottie/fish/data.json",
            repeat: true,
          ),
          Positioned(
            top: 68,
            left: 19,
            child: Image.asset(
              assetPath("main_mika_icon.png"),
            ),
          ),
          Container(
            alignment: Alignment.center,
            child: Stack(
              fit: StackFit.loose,
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  child: Image.asset(
                    fit: BoxFit.fill,
                    assetPath("button_bg_yellow_183.png"),
                    width: 182,
                    height: 54,
                  ),
                ),
                SizedBox(
                  width: 182,
                  height: 54,
                  child: GestureDetector(
                    onTap: () => _showInvite(),
                    child: Container(
                      color: Colors.transparent,
                      alignment: Alignment.center,
                      child: const Text(
                        "邀请Ta",
                        style: TextStyle(
                            color: Color(0xFF7C565B),
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 31, bottom: 31),
                  child: GestureDetector(
                    onTap: () {
                      _showInvite();
                    },
                    child: Image.asset(assetPath("main_mach_dialog_icon.png")),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
