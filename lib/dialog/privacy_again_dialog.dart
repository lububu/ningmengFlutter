import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../constant/ColorUtil.dart';
import '../core/constant/Configs.dart';
import '../route/Routes.dart';

/// 隐私政策二次弹窗
class PrivacyDgainDialog extends StatefulWidget {
  Function onCancel;
  Function onConfirm;

  PrivacyDgainDialog(
      {required this.onCancel, required this.onConfirm, Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PrivacyDgainDialog();
  }
}

class _PrivacyDgainDialog extends State<PrivacyDgainDialog> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/privacy_img3.webp'),
              fit: BoxFit.fill,
            ),
          ),
          padding:
              const EdgeInsets.only(top: 54, bottom: 44, left: 42, right: 42),
          margin: const EdgeInsets.only(left: 14, right: 14),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  'Mika',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorUtil.color_54342F,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                    fontFamily: 'jcytFont',
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  '个人信息保护指引',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorUtil.color_54342F,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                    fontFamily: 'jcytFont',
                  ),
                ),
                SizedBox(height: 55.h),
                Text(
                  '      您需要同意隐私政策和用户协议才能使用Mika哦。 如果您不同意，很遗憾我们无法为您提供服务。',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtil.color_845D5B,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                    height: 1.5,
                    fontFamily: 'jcytFont',
                  ),
                ),
                SizedBox(
                  height: 4.h,
                ),
                RichText(
                  text: TextSpan(
                    children: <TextSpan>[
                      TextSpan(
                          text: '      您可以阅读完整版',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_845D5B,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                            height: 1.5,
                            fontFamily: 'jcytFont',
                          )),
                      TextSpan(
                          text: '《隐私政策》',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_FDC390,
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
                      TextSpan(
                          text: '和',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_845D5B,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                            height: 1.5,
                            fontFamily: 'jcytFont',
                          )),
                      TextSpan(
                          text: '《用户协议》',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_FDC390,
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
                          text: '，来了解详细信息',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_845D5B,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                            height: 1.5,
                            fontFamily: 'jcytFont',
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        child: Container(
                          width: 110.w,
                          height: 44.h,
                          margin: const EdgeInsets.only(right: 13),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/images/login_dialog_one_left_btn.webp',),
                              fit: BoxFit.fill,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '不同意仅浏览',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_7D565B,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        onTap: () {
                          widget.onCancel();
                        },
                      ),
                      GestureDetector(
                        child: Container(
                          width: 110.w,
                          height: 44.h,
                          margin: const EdgeInsets.only(left: 13),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/login_dialog_one_right_btn.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '同意并进入',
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
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
