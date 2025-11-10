import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
showBlueprintRuleBottom() {
  Get.bottomSheet(
    enableDrag: false,
    PopScope(
      canPop: true,
      child: BlueprintRuleBottom(),
    ),
  );
}

/// 图纸说明弹窗
class BlueprintRuleBottom extends StatefulWidget {
  BlueprintRuleBottom();

  bool actor = true;

  @override
  State<StatefulWidget> createState() {
    return _BlueprintRuleBottomState();
  }
}

class _BlueprintRuleBottomState extends State<BlueprintRuleBottom> {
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
       Padding(padding: EdgeInsets.only(left: 30.w, right: 30.w),child:  Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisSize: MainAxisSize.min,
         children: [
           SizedBox(
             height: 58.w,
           ),
           const Align(
             alignment: Alignment.center,
             child: Text(
               "专题说明",
               style: TextStyle(
                   fontSize: 18,
                   height: 1,
                   fontFamily: FontFamily.jcytFont,
                   fontWeight: FontWeight.w700,
                   color: Color(0xff54342f)),
             ),),
           SizedBox(
             height: 70,
           ),
           RichText(
             text: TextSpan(children: [
               TextSpan(
                   text: '1.图纸为主题活动资源，未使用的图纸将会永久保存在背包中。',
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
           RichText(text: TextSpan(text: '2.图纸需要在对应的主题周赛活动中进行使用，活动结束时未使用完，需要等待下次不定期返场活动进行使用，请尽快使用。',
               style: TextStyle(
                 fontSize: 13.sp,
                 color: ColorUtil.color_845D5B,
                 fontWeight: FontWeight.w700,
                 decoration: TextDecoration.none,
                 height: 2,
                 fontFamily: 'jcytFont',
               ))),
           SizedBox(
             height: 40.w,
           ),
         ],
       ),),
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
