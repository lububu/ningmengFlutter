import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/text_input_limit.dart';
import '../../../../utils/utils.dart';

class ActWordCustomDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _ActWordCustomDialogState();
  }
}

class _ActWordCustomDialogState extends State<ActWordCustomDialog> {
  final promptInputController = TextEditingController();
  final focusNode = FocusNode();
  var promptNum = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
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
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, // 动态添加键盘高度作为底部内边距
        ),
        child: GestureDetector(
          onTap: (){
          },
          child: Center(
            child: Container(
              width: 306.w,
              height: 315.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 73.w,
                      child: Container(
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage(
                                    assetPath("wtd_set_edit_bg.png")),
                                fit: BoxFit.fill)),
                        height: 208.w,
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              width: 45.w,
                              height: 10.w,
                              margin: EdgeInsets.only(top: 30.w),
                              decoration: const BoxDecoration(
                                  color: Color(0xFFFEDC9A),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                            ),
                            Positioned(
                                top: 20.w,
                                child: Text(
                                  "题目",
                                  style: TextStyle(
                                      fontSize: 18.sp,
                                      color: const Color(0xFF7C565B),
                                      fontWeight: FontWeight.w700),
                                )),
                            Positioned(
                              left: 30.w,
                              top: 54.w,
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
                                          textAlign: TextAlign.center,
                                          autofocus: true,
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
                                  },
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
                                      "保存",
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: const Color(0xFF7C565B),
                                          fontFamily: FontFamily.jcytFont,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                )),
                          ],
                        ),
                      )),
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Image.asset(
                        width: 103.w,
                        height: 103.w,
                        fit: BoxFit.fill,
                        assetPath("act_custom_icon.webp")),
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
