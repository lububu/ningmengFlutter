import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/text_input_limit.dart';
import '../../../../utils/utils.dart';

///答题弹窗
class ActAnswerDialog extends StatefulWidget {
  var remindCount = 3;

  ActAnswerDialog(this.remindCount, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _ActAnswerDialogState();
  }
}

class _ActAnswerDialogState extends State<ActAnswerDialog> {
  final promptInputController = TextEditingController();
  final focusNode = FocusNode();
  var promptNum = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    focusNode.unfocus();
    promptInputController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (focusNode.hasFocus) {
          focusNode.unfocus();
          return;
        }
        Get.back();
      },
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom, // 动态添加键盘高度作为底部内边距
        ),
        child: GestureDetector(
          onTap: () {},
          child: Center(
            child: Container(
              width: 306.w,
              height: 320.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 41.w,
                      child: Container(
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage(
                                    assetPath("wtd_set_edit_bg.png")),
                                fit: BoxFit.fill)),
                        height: 250.w,
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              width: 72.w,
                              height: 10.w,
                              margin: EdgeInsets.only(top: 40.w),
                              decoration: const BoxDecoration(
                                  color: Color(0xFFFEDC9A),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                            ),
                            Positioned(
                                top: 33.w,
                                child: Text(
                                  "填写答案",
                                  style: TextStyle(
                                      fontSize: 18.sp,
                                      height: 1,
                                      color: const Color(0xFF7C565B),
                                      fontWeight: FontWeight.w700),
                                )),
                            Positioned(
                                top: 59.w,
                                child: Text(
                                  "还有${widget.remindCount}次机会呦～",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    height: 1,
                                    color: const Color(0xFF7C565B),
                                  ),
                                )),
                            Positioned(
                              left: 30.w,
                              top: 96.w,
                              right: 30.w,
                              child: Container(
                                height: 40.h,
                                padding:
                                    EdgeInsets.only(left: 14.w, right: 14.w),
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage(
                                            assetPath("chat_input_bg.png")))),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                          controller: promptInputController,
                                          focusNode: focusNode,
                                          autofocus: true,
                                          textAlign: TextAlign.center,
                                          cursorColor: ColorUtil.color_F8CC84,
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              color: ColorUtil.color_7C565B),
                                          decoration: InputDecoration(
                                            counterText: "",
                                            border: InputBorder.none,
                                            contentPadding:
                                                EdgeInsets.only(bottom: 6.h),
                                          ),
                                          inputFormatters: [LengthFormatter(6)],
                                          onChanged: (value) {
                                            setState(() {
                                              promptNum = value.isNotEmpty
                                                  ? value.length
                                                  : 0;
                                            });
                                          }),
                                    ),
                                    SizedBox(
                                      width: 8.w,
                                    ),
                                    if (promptNum <= 0)
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            '$promptNum',
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                color: ColorUtil.color_7C565B),
                                          ),
                                          Text(
                                            '/6',
                                            style: TextStyle(
                                                fontSize: 12.sp,
                                                color: ColorUtil.color_7C565B),
                                          )
                                        ],
                                      )
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                                bottom: 39.w,
                                child: GestureDetector(
                                  onTap: () {
                                    if (promptNum <= 0) {
                                      return;
                                    }
                                    Get.back(
                                        result: promptInputController.text);
                                  }.myThrottle(milliseconds: 1500),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 44.w,
                                    width: 182.w,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image: AssetImage(assetPath((promptNum >
                                                    0)
                                                ? "act_custom_dialog_confirm_select_bg.webp"
                                                : "act_custom_dialog_confirm_unselect_bg.webp")))),
                                    child: Text(
                                      "确认",
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Color((promptNum > 0)
                                              ? 0xFF7C565B
                                              : 0x7F7C565B),
                                          fontFamily: FontFamily.jcytFont,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                )),
                          ],
                        ),
                      )),
                  Positioned(
                    left: 27.w,
                    top: 0,
                    child: Image.asset(
                        width: 60.w,
                        height: 70.w,
                        fit: BoxFit.fill,
                        assetPath("act_answer_dialog_icon.webp")),
                  ),
                  Positioned(
                    bottom: 0,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Image.asset(
                          width: 30.w,
                          height: 30.w,
                          fit: BoxFit.fill,
                          assetPath("login_phone_dialog_close.png")),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
