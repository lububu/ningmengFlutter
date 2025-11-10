import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';

showPhoneVerificationLoginDialog(BuildContext context) {
  showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: ColorUtil.color_70A0A0A0,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child:
                PopScope(canPop: false, child: PhoneVerificationLoginDialog()),
          ),
        );
      });
}

/// 华为手机号登录弹窗
class PhoneVerificationLoginDialog extends StatefulWidget {


  PhoneVerificationLoginDialog({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PhoneVerificationLoginDialogState();
  }
}

class _PhoneVerificationLoginDialogState
    extends State<PhoneVerificationLoginDialog> {

  TextEditingController phoneController = TextEditingController();
  FocusNode phoneFocusNode = FocusNode();

  TextEditingController codeController = TextEditingController();
  FocusNode codeFocusNode = FocusNode();

  // 验证码长度
  int codeLength = 0;

  // 剩余秒数
  int _remainingSeconds = 60;
  // 定时器
  late Timer _timer;
  // 是否计时中
  bool isSimer = false;

  // 启动倒计时
  void _startTimer() {
    setState(() {
      isSimer = true;
    });
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_remainingSeconds == 0) {
          _stopTimer();
        } else {
          setState(() {
            _remainingSeconds--;
          });
        }
      },
    );
  }

  // 停止定时器
  void _stopTimer() {
    _timer.cancel();
    setState(() {
      _remainingSeconds = 60;
      isSimer = false;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 50),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 38, bottom: 38),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '手机号登录/注册',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 16.sp,
                          color: ColorUtil.color_7D565B,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'jcytFont',
                        ),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Container(
                        width: double.infinity,
                        height: 50.h,
                        margin: const EdgeInsets.only(left: 30, right: 30),
                        padding: const EdgeInsets.only(left: 14, right: 14),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage('assets/images/login_phone_dialog_input.png'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                focusNode: phoneFocusNode,
                                controller: phoneController,
                                keyboardType: TextInputType.number,
                                cursorColor: ColorUtil.color_F8CC84,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w600,
                                ),
                                decoration: InputDecoration(
                                  hintText: "请输入手机号",
                                  hintStyle: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_C4ABAD,
                                      fontWeight: FontWeight.w600),
                                  border: InputBorder.none,
                                ),
                                textAlign: TextAlign.left,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(11),
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[0-9]')), // 只允许输入数字
                                ],
                              ),
                            ),
                            GestureDetector(
                              child: Container(
                                width: 54.w,
                                height: 26.h,
                                margin: const EdgeInsets.only(left: 30),
                                decoration: isSimer == false ? const BoxDecoration(
                                  image: DecorationImage(
                                    image:
                                    AssetImage('assets/images/login_phone_dialog_send.png'),
                                    fit: BoxFit.fill, // 完全填充
                                  ),
                                ) : BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(13), // 圆角
                                  image: const DecorationImage(
                                    image:
                                    AssetImage('assets/images/login_phone_dialog_js.png'),
                                    fit: BoxFit.fill, // 完全填充
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  isSimer == false ? '验证码' : "${_remainingSeconds}s",
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      color: isSimer == false ? Colors.white : ColorUtil.color_EB8F26,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              onTap: (){
                                if(isSimer == false){
                                  if(phoneController.text.toString().length != 11){
                                    MyToastUtil.showFormalToast('请输入正确的手机号嗷～');
                                  }else{
                                    _startTimer();
                                  }
                                }else{
                                  MyToastUtil.showFormalToast('$_remainingSeconds秒后可以再次发送验证码哦~');
                                }
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Container(
                        width: double.infinity,
                        height: 50.h,
                        margin: const EdgeInsets.only(left: 30, right: 30),
                        padding: const EdgeInsets.only(left: 14, right: 14),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage('assets/images/login_phone_dialog_input.png'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                focusNode: codeFocusNode,
                                controller: codeController,
                                keyboardType: TextInputType.number,
                                cursorColor: ColorUtil.color_F8CC84,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                    fontWeight: FontWeight.w600,
                                ),
                                decoration: InputDecoration(
                                  hintText: "请输入验证码",
                                  hintStyle: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_C4ABAD,
                                      fontWeight: FontWeight.w600),
                                  border: InputBorder.none,
                                ),
                                textAlign: TextAlign.left,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(6),
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[0-9]')), // 只允许输入数字
                                ],
                                onChanged: (value){
                                  setState(() {
                                    if(value.isNotEmpty){
                                      codeLength = value.length;
                                    }else{
                                      codeLength = 0;
                                    }
                                  });
                                },
                              ),
                            ),
                            Text(
                              '$codeLength/6',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_C4ABAD,
                                  fontWeight: FontWeight.w600),
                            )
                          ],
                        ),
                      ),
                      GestureDetector(
                        child: Container(
                          width: double.infinity,
                          height: 44.h,
                          margin: const EdgeInsets.only(
                              top: 30, left: 60, right: 60),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(codeLength == 6 && phoneController.text.toString().length == 11 ? 'assets/images/jc_yes.webp' : 'assets/images/jc_not.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '确认',
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: codeLength == 6 && phoneController.text.toString().length == 11 ? ColorUtil.color_7C565B : ColorUtil.color_507C565B),
                          ),
                        ),
                        onTap: () {
                          if(phoneController.text.toString().length != 11){
                            MyToastUtil.showFormalToast('请输入正确的手机号嗷～');
                          }else if(codeLength != 6){
                            MyToastUtil.showFormalToast('验证码错误嗷～');
                          }else{

                          }
                        },
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 12,
                child: Image.asset(
                  'assets/images/login_phone_dialog_img.png',
                  fit: BoxFit.fill,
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
            'assets/images/login_phone_dialog_close.png',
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
