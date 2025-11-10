import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:oktoast/oktoast.dart';

import '../../constant/ColorUtil.dart';

/// 通用toast消息提示工具类
class MyToastUtil{

  @Deprecated("该方法是上架包版本使用，已废弃")
  static void showMyToast(String msg) {
    var w = Center(
      child: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 6),
        decoration: BoxDecoration(
          color: ColorUtil.color_F3A2CC,
          border: Border.all(
            color: ColorUtil.color_54342F,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: Text(
                msg,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontFamily: 'jcytFont',
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Image.asset(
                'assets/images/toast_img.png',
              ),
            )
          ],
        ),
      ),
    );
    showToastWidget(w);
  }

  static void showFormalToast(String msg, {ToastPosition mPosition = ToastPosition.center}) {
    var w = Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 14, bottom: 14),
      decoration: BoxDecoration(
        color: ColorUtil.color_F7C592,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/toast_img1.webp',
            width: 27.w,
            height: 21.w,
          ),
          SizedBox(width: 12.w,),
          Text(
            msg,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorUtil.color_7D565B,
              fontFamily: 'jcytFont',
            ),
          )
        ],
      ),
    );
    showToastWidget(w,position: mPosition);
  }

  /// 顶部横幅
  static showTopRawSnackbar(String str){
    Get.rawSnackbar(
      snackPosition: SnackPosition.TOP,
      messageText: Text(
        str,
        style: TextStyle(
          color: ColorUtil.color_54342F,
          fontSize: 14.sp,
        ),
      ),
      backgroundColor: ColorUtil.color_EBBD72,
      borderRadius: 15,
      margin: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 8),
      dismissDirection: DismissDirection.horizontal,
      animationDuration: const Duration(milliseconds: 300),
    );
  }

}