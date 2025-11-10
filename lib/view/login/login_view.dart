import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/utils.dart';

import '../../constant/ColorUtil.dart';
import '../../core/constant/Configs.dart';
import '../../dialog/login_phone_dialog.dart';
import '../../route/Routes.dart';
import 'login_logic.dart';
import 'login_state.dart';

/// 登录页
class LoginPage extends StatelessWidget {
  LoginPage({Key? key}) : super(key: key);

  final LoginLogic logic = Get.put(LoginLogic());
  final LoginState state = Get.find<LoginLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // 手机号登录
              /*Container(
              alignment: Alignment.topRight,
              height: 27.h,
              margin: EdgeInsets.only(top: state.statusBarHeight.value + 16),
              child: GestureDetector(
                child: Image.asset(
                  'assets/images/login_hw.png',
                ),
                onTap: (){
                  // logic.devicesLogin();
                  showPhoneLoginDialog(context);
                },
              ),
            ),
            SizedBox(height: 100.h),*/

              Row(
                spacing: 20.w,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                      width: 20.w,
                      height: 15.w,
                      fit: BoxFit.fill,
                      assetPath("login_page_title_indicator.webp")),

                  Text('Mika我呀，批准你加入啦',
                      style: TextStyle(
                          fontSize: 17.sp,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7D565B)),
                  Image.asset(
                      width: 20.w,
                      height: 15.w,
                      fit: BoxFit.fill,
                      assetPath("login_page_title_indicator.webp")),

                ],
              ),
              SizedBox(height: 8.h),
              Text('闺闺加载中，50%',
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: ColorUtil.color_908585)),
              SizedBox(height: 59.h),
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 112.w,
                        height: 120.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/login_img1.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/login_img3.webp',
                                width: 92.w,
                                height: 92.w,
                              )
                            ],
                          ),
                        ),
                      ),
                      Image.asset(
                        'assets/images/login_img2.webp',
                        width: 37.w,
                        height: 39.w,
                      )
                    ],
                  ),
                  Container(
                    width: 340.w,
                    constraints: BoxConstraints(
                      minHeight: 390.h
                    ),
                    margin: const EdgeInsets.only(top: 64),
                    padding: const EdgeInsets.only(bottom: 40),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/login_bg1.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Container(
                      margin:
                      EdgeInsets.only(top: Platform.isAndroid ? 125 : 100),
                      child: Column(
                        children: [
                          Column(
                            children: [
                              Visibility(
                                visible: state.isShowAppleLogin.value,
                                child: GestureDetector(
                                  child: Container(
                                    height: 52.h,
                                    margin: const EdgeInsets.only(
                                        left: 26, right: 26),
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/login_apple_bg.webp'),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/login_apple.webp',
                                          width: 28.w,
                                          height: 28.w,
                                        ),
                                        Container(
                                          alignment: Alignment.center,
                                          margin:
                                          const EdgeInsets.only(left: 4),
                                          child: Text(
                                            '通过Apple登录',
                                            style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: ColorUtil.color_54342F),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {
                                    logic.loginInspect("APPLE");
                                  },
                                ),
                              ),
                              Obx(
                                    () => Visibility(
                                  visible: state.isQQInstalled.value,
                                  child: GestureDetector(
                                    child: Container(
                                      height: 52.h,
                                      margin: EdgeInsets.only(
                                          top: state.isShowAppleLogin.value ==
                                              true
                                              ? 22
                                              : 0,
                                          left: 26,
                                          right: 26),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/login_qq_bg.webp'),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/login_qq.webp',
                                            width: 28.w,
                                            height: 28.w,
                                          ),
                                          Container(
                                            alignment: Alignment.center,
                                            margin:
                                            const EdgeInsets.only(left: 4),
                                            child: Text(
                                              'QQ登录',
                                              style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                  ColorUtil.color_54342F),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      logic.loginInspect("QQ");
                                    },
                                  ),
                                ),
                              ),
                              Obx(
                                    () => Visibility(
                                  visible: state.isWXInstalled.value,
                                  child: GestureDetector(
                                    child: Container(
                                      height: 52.h,
                                      margin: EdgeInsets.only(
                                          top: Platform.isAndroid ? 40 : 22,
                                          left: 26,
                                          right: 26),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/login_wechat_bg.webp'),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/login_wechat.webp',
                                            width: 28.w,
                                            height: 28.w,
                                          ),
                                          Container(
                                            alignment: Alignment.center,
                                            margin:
                                            const EdgeInsets.only(left: 4),
                                            child: Text(
                                              '微信登录',
                                              style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                  ColorUtil.color_54342F),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      logic.loginInspect("WECHAT");
                                    },
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: state.isHW.value,
                                child: Container(
                                  margin: const EdgeInsets.only(top: 30, bottom: 6),
                                  child: GestureDetector(
                                    child: Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        Container(
                                          width: 100.w,
                                          height: 12.h,
                                          decoration: BoxDecoration(
                                            color: ColorUtil.color_fff3ce,
                                            borderRadius:
                                            BorderRadius.circular(14),
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(
                                              bottom: 4, left: 48, right: 48),
                                          child: Text(
                                            '游客登录',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              decoration: TextDecoration.none,
                                              fontSize: 14.sp,
                                              color: ColorUtil.color_93787B,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'jcytFont',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    onTap: () {
                                      logic.devicesLogin();
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                child: Container(
                                  color: Colors.transparent,
                                  padding: const EdgeInsets.only(
                                      left: 8, top: 12, bottom: 12),
                                  margin: const EdgeInsets.only(top: 2),
                                  child: Obx(() => Image.asset(
                                    state.isSelect.value == false
                                        ? 'assets/images/login_select_n.webp'
                                        : 'assets/images/login_select_y.webp',
                                    fit: BoxFit.fill,
                                    width: 20.w, // 固定宽度
                                    height: 20.h, // 固定高度
                                  )),
                                ),
                                onTap: () {
                                  logic.selectAgreement();
                                },
                              ),
                              SizedBox(width: 8.w),
                              RichText(
                                text: TextSpan(
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: '登录即代表同意',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_675A52,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                    TextSpan(
                                        text: '《用户协议》',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_D59928,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.toNamed(Routes.webview,
                                                parameters: {
                                                  "url":
                                                  Configs.USER_AGREEMENT_URL,
                                                  "title": '用户协议',
                                                });
                                          }),
                                    TextSpan(
                                        text: '和',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_675A52,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                    TextSpan(
                                        text: '《隐私政策》',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_D59928,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.toNamed(Routes.webview,
                                                parameters: {
                                                  "url":
                                                  Configs.PRIVACY_POLICY_URL,
                                                  "title": '隐私政策',
                                                });
                                          }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
