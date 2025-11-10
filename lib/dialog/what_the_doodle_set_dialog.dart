import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../bean/picture_question_bean.dart';
import '../constant/ColorUtil.dart';
import '../utils/text_input_limit.dart';

/// 你画我猜，编辑弹窗
showWhatTheDoodleEditDialog(
    BuildContext context, PictureQuestionItems question, Function onConfirm) {
  showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (_) {
        return WhatTheDoodleEditDialog(
            question: question, onConfirm: onConfirm);
      });
}

class WhatTheDoodleEditDialog extends StatefulWidget {
  PictureQuestionItems question;
  Function onConfirm;

  WhatTheDoodleEditDialog(
      {required this.question, required this.onConfirm, Key? key})
      : super(key: key);

  @override
  State<WhatTheDoodleEditDialog> createState() =>
      _WhatTheDoodleEditDialogState();
}

class _WhatTheDoodleEditDialogState extends State<WhatTheDoodleEditDialog> {
  late final TextEditingController topicInputController;
  late final FocusNode topicInputFocusNode;

  late final TextEditingController promptInputController;
  late final FocusNode promptInputFocusNode;

  int topicNum = 0;
  int promptNum = 0;

  @override
  void initState() {
    super.initState();

    topicInputController =
        TextEditingController(text: widget.question.question ?? '');
    topicInputFocusNode = FocusNode();

    promptInputController =
        TextEditingController(text: widget.question.title ?? '');
    promptInputFocusNode = FocusNode();

    topicNum = topicInputController.text.length;
    promptNum = promptInputController.text.length;
  }

  @override
  void dispose() {
    topicInputController.dispose();
    topicInputFocusNode.dispose();

    promptInputController.dispose();
    promptInputFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 34, right: 34),
                      child: Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(top: 24.h),
                        padding: EdgeInsets.only(
                            top: 56.h, bottom: 36.h, left: 28.w, right: 23.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                                AssetImage('assets/images/wtd_set_edit_bg.png'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  '题目',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 40.h,
                                    margin: EdgeInsets.only(
                                      left: 8.w,
                                    ),
                                    padding: EdgeInsets.only(
                                        left: 12.w, right: 12.w),
                                    decoration: BoxDecoration(
                                        color: ColorUtil.color_F6F6F6,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: TextField(
                                              autofocus: true,
                                              controller: topicInputController,
                                              focusNode: topicInputFocusNode,
                                              textAlign: TextAlign.left,
                                              cursorColor:
                                                  ColorUtil.color_F8CC84,
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color:
                                                      ColorUtil.color_6C6058),
                                              decoration: InputDecoration(
                                                counterText: "",
                                                border: InputBorder.none,
                                                contentPadding: EdgeInsets.only(
                                                    bottom: 6.h),
                                              ),
                                              inputFormatters: [
                                                LengthFormatter(6)
                                              ],
                                              onChanged: (value) {
                                                setState(() {
                                                  topicNum = value.isNotEmpty
                                                      ? value.characters.length
                                                      : 0;
                                                });
                                              }),
                                        ),
                                        SizedBox(
                                          width: 8.w,
                                        ),
                                        Text(
                                          '$topicNum/6',
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              color: ColorUtil.color_C4ABAD),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 24.h,
                            ),
                            Row(
                              children: [
                                Text(
                                  '提示',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 40.h,
                                    margin: EdgeInsets.only(
                                      left: 8.w,
                                    ),
                                    padding: EdgeInsets.only(
                                        left: 12.w, right: 12.w),
                                    decoration: BoxDecoration(
                                        color: ColorUtil.color_F6F6F6,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: TextField(
                                              controller: promptInputController,
                                              focusNode: promptInputFocusNode,
                                              textAlign: TextAlign.left,
                                              cursorColor:
                                                  ColorUtil.color_F8CC84,
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color:
                                                      ColorUtil.color_6C6058),
                                              decoration: InputDecoration(
                                                counterText: "",
                                                border: InputBorder.none,
                                                contentPadding: EdgeInsets.only(
                                                    bottom: 6.h),
                                              ),
                                              inputFormatters: [
                                                LengthFormatter(8)
                                              ],
                                              onChanged: (value) {
                                                setState(() {
                                                  promptNum = value.isNotEmpty
                                                      ? value.characters.length
                                                      : 0;
                                                });
                                              }),
                                        ),
                                        SizedBox(
                                          width: 8.w,
                                        ),
                                        Text(
                                          '$promptNum/8',
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              color: ColorUtil.color_C4ABAD),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                    child: Container(
                                      width: 110.w,
                                      height: 44.h,
                                      margin: const EdgeInsets.only(right: 15),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: const AssetImage(
                                              'assets/images/login_dialog_one_left_btn.webp'),
                                          fit: BoxFit.fill,
                                          colorFilter: ColorFilter.mode(
                                              Colors.white.withOpacity(
                                                  topicInputController.text.isNotEmpty || promptInputController
                                                              .text.isNotEmpty
                                                      ? 1.0
                                                      : 0.7),
                                              BlendMode.modulate),
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '清空',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: ColorUtil.color_7D565B
                                              .withOpacity(topicInputController
                                                          .text.isNotEmpty ||
                                                      promptInputController
                                                          .text.isNotEmpty
                                                  ? 1.0
                                                  : 0.7),
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.none,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      if (topicInputController
                                              .text.isNotEmpty ||
                                          promptInputController
                                              .text.isNotEmpty) {
                                        // 清空输入框
                                        topicInputController.clear();
                                        promptInputController.clear();
                                        // 重置计数
                                        setState(() {
                                          topicNum = 0;
                                          promptNum = 0;
                                        });
                                      }
                                    }),
                                GestureDetector(
                                  child: Container(
                                    width: 110.w,
                                    height: 44.h,
                                    margin: const EdgeInsets.only(left: 15),
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: const AssetImage(
                                            'assets/images/login_dialog_one_right_btn.webp'),
                                        fit: BoxFit.fill,
                                        colorFilter: ColorFilter.mode(
                                            Colors.white.withOpacity(
                                                topicInputController
                                                            .text.isNotEmpty &&
                                                        promptInputController
                                                            .text.isNotEmpty
                                                    ? 1.0
                                                    : 0.7),
                                            BlendMode.modulate),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '保存',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_7D565B
                                            .withOpacity(topicInputController
                                                        .text.isNotEmpty &&
                                                    promptInputController
                                                        .text.isNotEmpty
                                                ? 1.0
                                                : 0.7),
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                  onTap: () {
                                    if (topicInputController.text.isNotEmpty &&
                                        promptInputController.text.isNotEmpty) {
                                      MyToastUtil.showFormalToast('保存成功~');
                                      Get.back();
                                      widget.onConfirm(PictureQuestionItems(
                                          widget.question.id,
                                          topicInputController.text,
                                          promptInputController.text,
                                          '',
                                          widget.question.mikaTip,
                                          widget.question.fish,
                                      isUp: true, isSelect: widget.question.isSelect));
                                    }
                                  },
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18.w,
                      child: Image.asset(
                        'assets/images/wtd_set_edit_img.png',
                        fit: BoxFit.fill,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 18.h,
                ),
                GestureDetector(
                  child: Container(
                    width: 80.w,
                    alignment: Alignment.center,
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Image.asset(
                      'assets/images/wtd_set_edit_close.png',
                    ),
                  ),
                  onTap: () {
                    Get.back();
                  },
                )
              ],
            ),
          ),
        ),
      ),
      onTap: () {
        bool isTopicFocused = topicInputFocusNode.hasFocus; // 题目输入框是否获得焦点
        bool isPromptFocused = promptInputFocusNode.hasFocus; // 提示输入框是否获得焦点
        if (!isTopicFocused && !isPromptFocused) {
          Get.back();
        } else {
          FocusScope.of(context).unfocus();
        }
      },
    );
  }
}
