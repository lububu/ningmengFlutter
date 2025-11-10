import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/dialog/version/version_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';

class MarketingAuditFailedDialog extends Dialog {

  /// 审核失败原因
  String faileStr;

  MarketingAuditFailedDialog({
    required this.faileStr,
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
            child: Column(
              children: [
                SizedBox(
                  height: 54.h,
                ),
                Text(
                  "审核失败啦",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    decoration: TextDecoration.none,
                    fontFamily: FontFamily.jcytFont,
                    color: ColorUtil.color_845D5B,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(left: 38.w, right: 38.w),
                  margin: EdgeInsets.only(top: 15.h),
                  child: Text(
                    "$faileStr，请重新发布吧",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      decoration: TextDecoration.none,
                      fontFamily: FontFamily.jcytFont,
                      color: ColorUtil.color_845D5B,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ),
                GestureDetector(
                  child: Container(
                      width: 112.w,
                      height: 44.w,
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 20.h),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                'assets/images/login_dialog_one_right_btn.webp'),
                          )),
                      child: const Text("我知道啦",
                          style: TextStyle(
                              fontSize: 14,
                              decoration: TextDecoration.none,
                              fontFamily: FontFamily.jcytFont,
                              color: ColorUtil.color_7C565B,
                              fontWeight: FontWeight.w700)
                      )
                  ),
                  onTap: (){
                    Get.back();
                  },
                ),
              ],
            ),
          ),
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
