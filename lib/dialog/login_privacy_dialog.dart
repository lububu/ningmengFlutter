import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../constant/ColorUtil.dart';
import '../core/constant/Configs.dart';
import '../route/Routes.dart';

/// 登录协议弹窗
class LoginPrivacyDialog extends StatefulWidget {
  Function onCancel;
  Function onConfirm;

  LoginPrivacyDialog(
      {required this.onCancel, required this.onConfirm, Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _LoginPrivacyDialog();
  }
}

class _LoginPrivacyDialog extends State<LoginPrivacyDialog> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 65),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 50, bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(
                            bottom: 4, left: 20, right: 20),
                        child: Column(
                          children: [
                            Text(
                              '为了更好地保障您的合法权益，请您阅读并同意以下协议',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                                height: 1.5,
                                fontFamily: 'jcytFont',
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            RichText(
                              text: TextSpan(
                                children: <TextSpan>[
                                  TextSpan(
                                      text: '《用户协议》',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_F7C86F,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.none,
                                        height: 1.5,
                                        fontFamily: 'jcytFont',
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Get.toNamed(Routes.webview, parameters: {
                                            "url": Configs.USER_AGREEMENT_URL,
                                            "title": '用户协议',
                                          });
                                        }),
                                  TextSpan(
                                      text: '  和  ',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_54342F,
                                        fontWeight: FontWeight.w400,
                                        decoration: TextDecoration.none,
                                        height: 1.5,
                                        fontFamily: 'jcytFont',
                                      )),
                                  TextSpan(
                                      text: '《隐私政策》',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_F7C86F,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.none,
                                        height: 1.5,
                                        fontFamily: 'jcytFont',
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Get.toNamed(Routes.webview, parameters: {
                                            "url": Configs.PRIVACY_POLICY_URL,
                                            "title": '隐私政策',
                                          });
                                        }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_left_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '不同意',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              widget.onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '同意',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              widget.onConfirm();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 18,
                child: Image.asset(
                  'assets/images/login_img4.webp',
                  width: 77.w,
                  height: 96.w,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        GestureDetector(
          child: Image.asset(
            'assets/images/login_dialog_one_close.webp',
            width: 35.w,
            height: 35.w,
            fit: BoxFit.fill,
          ),
          onTap: () {
            Get.back();
          },
        )
      ],
    );
  }
}
