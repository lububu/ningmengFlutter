import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/dialog/version/version_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';

class PositiveReviewDialog extends Dialog {
  const PositiveReviewDialog({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
              width: 306.w,
              height: 208.w,
              margin: EdgeInsets.only(top: 91.w, bottom: 63.w),
              decoration: const BoxDecoration(
                  image: DecorationImage(
                image: AssetImage('assets/images/login_dialog_one_bg.webp'),
                fit: BoxFit.fill,
              )),
              child: Stack(alignment: Alignment.center, children: [
                Positioned(
                    top: 50.w,
                    child: const Text(
                      "Mika制作组打工不易，\n能给我们个好评嘛~",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        decoration: TextDecoration.none,
                        height: 1.5,
                        fontFamily: FontFamily.jcytFont,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700,
                      ),
                    )),
                Positioned(
                    bottom: 40.w,
                    left: 29.w,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                          width: 111.w,
                          height: 44.w,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                              image: DecorationImage(
                            image: AssetImage(
                                'assets/images/login_dialog_one_left_btn.webp'),
                          )),
                          child: const Text("下次一定",
                              style: TextStyle(
                                  fontSize: 14,
                                  decoration: TextDecoration.none,
                                  fontFamily: FontFamily.jcytFont,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w700))),
                    )),
                Positioned(
                    bottom: 40.w,
                    right: 29.w,
                    child: GestureDetector(
                      onTap: () {
                        if (Platform.isIOS) {
                          VersionUtil.launchIosAppStore();
                        } else {
                          PluginTtadPlatform.instance.launchAndroidAppStore();
                        }
                        Get.back();
                      },
                      child: Container(
                          width: 111.w,
                          height: 44.w,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                              image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                'assets/images/login_dialog_one_right_btn.webp'),
                          )),
                          child: const Text("前往",
                              style: TextStyle(
                                  fontSize: 14,
                                  decoration: TextDecoration.none,
                                  fontFamily: FontFamily.jcytFont,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w700))),
                    ))
              ])),
          Image.asset("assets/images/positive_review_dialog_top_icon.webp",
              fit: BoxFit.fill, width: 298.w, height: 135.w),
          Positioned(
            bottom: 0,
            child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.all(10.w),
                  child: Image.asset("assets/images/login_dialog_one_close.webp",
                      fit: BoxFit.fill, width: 35.w, height: 35.w),
                )),
          )
        ],
      ),
    );
  }
}
