import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import 'login_phone_verification_dialog.dart';

showPhoneLoginDialog(BuildContext context) {
  showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: ColorUtil.color_70A0A0A0,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(
              canPop: false,
              child: PhoneLoginDialog()
          ),
        );
      });
}

/// 华为手机号登录弹窗
class PhoneLoginDialog extends StatefulWidget {

  PhoneLoginDialog(
      {
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PhoneLoginDialogState();
  }
}

class _PhoneLoginDialogState extends State<PhoneLoginDialog> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(),
        ),
        GestureDetector(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: 139.h,
                margin:
                const EdgeInsets.only(top: 58, left: 18, right: 18),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/login_phone_dialog_bg.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '手机号登录',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
              Positioned(
                left: 38,
                child: Image.asset(
                  'assets/images/login_phone_dialog_img.png',
                ),
              )
            ],
          ),
          onTap: (){
            Get.back();
            showPhoneVerificationLoginDialog(context);
          },
        ),
        GestureDetector(
          child: Container(
            width: double.infinity,
            height: 56.h,
            margin:
            const EdgeInsets.only(top: 28, left: 36, right: 36, bottom: 46),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/jc_not.webp'),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '取消',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7C565B),
            ),
          ),
          onTap: (){
            Get.back();
          },
        )
      ],
    );
  }
}
