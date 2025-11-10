import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';

///你说我猜的规则弹窗
class SayAndGuessRuleDialog extends StatefulWidget {
  SayAndGuessRuleDialog(this.actor);

  bool actor = true;

  @override
  State<StatefulWidget> createState() {
    return _SayAndGuessRuleState();
  }
}

class _SayAndGuessRuleState extends State<SayAndGuessRuleDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            right: 0,
            child: Image.asset(
                fit: BoxFit.fill,
                assetPath("act_and_guess_rule_dialog_bg.webp"))),
        Padding(
          padding: EdgeInsets.only(left: 30.w, right: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 58.w,
              ),
              const Align(
                alignment: Alignment.center,
                child: Text(
                  "你说我猜规则",
                  style: TextStyle(
                      fontSize: 18,
                      height: 1,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff54342f)),
                ),
              ),
              SizedBox(
                height: 70,
              ),
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: '1.你是',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        height: 2,
                        fontFamily: 'jcytFont',
                      )),
                  TextSpan(
                      text: '${widget.actor ? "【出题方】" : "【答题方】"}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xfffea95f),
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        height: 2,
                        fontFamily: 'jcytFont',
                      )),
                  TextSpan(
                      text:
                          '${widget.actor ? "，需要通过语音等方式，引导对方做出正确选择" : "，需要通过对方的引导，做出正确选择"}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        height: 2,
                        fontFamily: 'jcytFont',
                      )),
                ]),
              ),
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text:
                          '${widget.actor ? "2.描述方式有:语音、文字、表情包、图片；" : "2.答题期间你们的沟通方式有:语音、文字、表情包、图片；"}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        height: 2,
                        fontFamily: 'jcytFont',
                      )),
                  TextSpan(
                      text: '${widget.actor ? "描述次数无限制" : "沟通次数无限制"}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xfffea95f),
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        height: 2,
                        fontFamily: 'jcytFont',
                      )),
                ]),
              ),
              widget.actor
                  ? RichText(
                      text: TextSpan(
                          text: '4.对方在有限次数内回答正确，则挑战成功；反之则挑战失败',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: ColorUtil.color_845D5B,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                            height: 2,
                            fontFamily: 'jcytFont',
                          )))
                  : RichText(
                      text: TextSpan(children: [
                        TextSpan(
                            text:
                                '3.你共有',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.none,
                              height: 2,
                              fontFamily: 'jcytFont',
                            )),
                        TextSpan(
                            text: "2次答题机会",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xfffea95f),
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.none,
                              height: 2,
                              fontFamily: 'jcytFont',
                            )),
                        TextSpan(
                            text: "，点击“",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.none,
                              height: 2,
                              fontFamily: 'jcytFont',
                            )),
                        if (!widget.actor)
                          TextSpan(
                              text: '选择答案',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: const Color(0xfffea95f),
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                                height: 2,
                                fontFamily: 'jcytFont',
                              )),
                        if (!widget.actor)
                          TextSpan(
                              text: '”进行回答；在次数内回答正确，则挑战成功；反之则挑战失败',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: ColorUtil.color_845D5B,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                                height: 2,
                                fontFamily: 'jcytFont',
                              )),
                      ]),
                    ),
              SizedBox(
                height: 40.w,
              ),
            ],
          ),
        ),
        Positioned(
            top: 10.w,
            right: 0,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                padding: EdgeInsets.all(7.w),
                child: Image.asset(
                    width: 25.w,
                    height: 25.w,
                    fit: BoxFit.fill,
                    assetPath("phone_dialog_close.webp")),
              ),
            )),
      ],
    );
  }
}
