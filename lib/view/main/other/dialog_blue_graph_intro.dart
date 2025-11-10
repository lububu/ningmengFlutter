import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

showBlueGraphIntroDialog() {
  Get.bottomSheet(DialogBlueGraphIntro());
}

///图纸描述弹窗
class DialogBlueGraphIntro extends StatelessWidget {
  const DialogBlueGraphIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
            left: 0,
            top: 0,
            right: 0,
            child:UnconstrainedBox(child:  Image.asset(
                width: 375.w,
                fit: BoxFit.fitWidth,
                assetPath("act_and_guess_rule_dialog_bg.webp")),)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 58.w,
            ),
            Text(
              "图纸说明",
              style: TextStyle(
                  fontSize: 18.sp,
                  height: 1,
                  fontFamily: FontFamily.jcytFont,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff54342f)),
            ),
            SizedBox(
              height: 77.w,
            ),
            Container(
              margin: EdgeInsets.only(left: 30.w, right: 30.w),
              child: Text(
                "图纸需要在对应的主题周赛活动中进行使用，活动结束时未使用完，需要等待下次不定期返场活动进行使用",
                style: TextStyle(
                    fontSize: 13.sp,
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff845D5B)),
              ),
            ),
            SizedBox(
              height: 40.w,
            ),
          ],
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
