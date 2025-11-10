import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/view/tacit/qa/edit/qa_edit_logic.dart';
import 'package:mika/view/tacit/qa/edit/qa_edit_state.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../constant/text_field.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../utils/chinese_input_formatter.dart';
import '../../../../utils/text_input_limit.dart';

/// Mika你问我猜编辑
class QaEditPage extends StatelessWidget {
  QaEditPage({Key? key}) : super(key: key);

  final QaEditLogic logic = Get.put(QaEditLogic());
  final QaEditState state = Get.find<QaEditLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage('assets/images/qa_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Obx(() => MyAppBar(
                  context,
                  true,
              titleImg: 'assets/images/tacit_appbar_qa_img.png',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                  rightImg: state.clearBtnState.value
                      ? 'assets/images/qa_edit_clear_img_y.png'
                      : 'assets/images/qa_edit_clear_img.png',
                  onRightClick: () {
                    if (state.clearBtnState.value) {
                      showPublicDizzyDialog(
                          context, '确定清空内容吗？', '取消', '清空', () {}, () {
                        logic.onClear();
                      }, showCloseBtn: false);
                    }
                  },
                )),
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: 50.w,
                    height: 38.w,
                    margin: const EdgeInsets.only(top: 20),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/my_tx.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "问题",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7D565B),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: 64.w,
                        height: 8.h,
                        decoration: BoxDecoration(
                          color: ColorUtil.color_FAD6B4,
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                      ),
                      Text(
                        '（考考Ta）',
                        style: TextStyle(
                            fontSize: 13.sp, color: ColorUtil.color_7C565B),
                      )
                    ],
                  ),
                  _buildSubject(),
                  _buildAnswer(),
                  _buildBtn()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 题目
  Widget _buildSubject() {
    return GestureDetector(
      child: Stack(
        children: [
          Container(
              width: double.infinity,
              height: 116.h,
              margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
              padding: const EdgeInsets.only(left: 48, right: 48, bottom: 12),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/subject_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.center,
              child: Obx(() => Text(
                    state.questionText.value,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: ColorUtil.color_845D5B),
                  ))),
          // 编辑
          Positioned(
            right: 30,
            top: 18,
            child: Image.asset(
              'assets/images/qa_edit_img.png',
              width: 34.w,
              height: 34.h,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
      onTap: () {
        showInputLayout(0);
      },
    );
  }

  /// 答案
  Widget _buildAnswer() {
    return Expanded(
      child: Center(
        child: Container(
          width: double.infinity,
          height: 400.h,
          margin: const EdgeInsets.only(top: 10, left: 15, right: 15),
          padding:
              const EdgeInsets.only(left: 22, right: 22, top: 28, bottom: 28),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/subject_list_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Obx(() => Column(
                children: [
                  Text(
                    '选项',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_7C565B,
                    ),
                  ),
                  SizedBox(height: 8.h,),
                  GestureDetector(
                    child: Container(
                      width: double.infinity,
                      height: 70.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/slices_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.only(left: 10.w, right: 4.w),
                            child: Text(
                              '1.',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtil.color_7C565B),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                state.answerOneText.value,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: state.answerOneText.value == '必填' ? ColorUtil.color_507C565B : ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'pingfangFont',
                                ),
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(right: 6.w),
                            child: Image.asset(
                                'assets/images/qa_edit_xx_img.png'),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      showInputLayout(1);
                    },
                  ),
                  GestureDetector(
                    child: Stack(
                      children: [
                        Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..scale(-1.0, 1.0),
                          child: Container(
                            width: double.infinity,
                            height: 70.h,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/slices_n.png'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: 70.h,
                          alignment: Alignment.center,
                          child: Row(
                            children: [
                              Container(
                                alignment: Alignment.centerLeft,
                                margin: EdgeInsets.only(left: 10.w, right: 4.w),
                                child: Text(
                                  '2.',
                                  style: TextStyle(
                                      fontSize: 13.sp,
                                      color: ColorUtil.color_7C565B),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Text(
                                    state.answerTwoText.value,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: state.answerTwoText.value == '必填' ? ColorUtil.color_507C565B : ColorUtil.color_7C565B,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'pingfangFont',
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                alignment: Alignment.centerRight,
                                margin: EdgeInsets.only(right: 6.w),
                                child: Image.asset(
                                    'assets/images/qa_edit_xx_img.png'),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    onTap: () {
                      showInputLayout(2);
                    },
                  ),
                  GestureDetector(
                    child: Container(
                      width: double.infinity,
                      height: 70.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/slices_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.only(left: 10.w, right: 4.w),
                            child: Text(
                              '3.',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtil.color_7C565B),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(right: 12),
                              child: Text(
                                state.answerThreeText.value,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: state.answerThreeText.value == '非必填' ? ColorUtil.color_507C565B : ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'pingfangFont',
                                ),
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(right: 6.w),
                            child: Image.asset(
                                'assets/images/qa_edit_xx_img.png'),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      showInputLayout(3);
                    },
                  ),
                  GestureDetector(
                      child: Stack(
                        children: [
                          Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..scale(-1.0, 1.0),
                            child: Container(
                              width: double.infinity,
                              height: 70.h,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('assets/images/slices_n.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            height: 70.h,
                            alignment: Alignment.center,
                            child: Row(
                              children: [
                                Container(
                                  alignment: Alignment.centerLeft,
                                  margin: EdgeInsets.only(left: 10.w, right: 4.w),
                                  child: Text(
                                    '4.',
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        color: ColorUtil.color_7C565B),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.only(right: 12),
                                    child: Text(
                                      state.answerFourText.value,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: state.answerFourText.value == '非必填' ? ColorUtil.color_507C565B : ColorUtil.color_7C565B,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'pingfangFont',
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.centerRight,
                                  margin: EdgeInsets.only(right: 6.w),
                                  child: Image.asset(
                                      'assets/images/qa_edit_xx_img.png'),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    onTap: () {
                      showInputLayout(4);
                    },
                  )
                ],
              )),
        ),
      ),
    );
  }

  /// 保存按钮
  Widget _buildBtn() {
    return GestureDetector(
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Obx(() => Container(
            width: double.infinity,
            height: 56.h,
            margin:
            const EdgeInsets.only(top: 44, left: 36, right: 36, bottom: 36),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(state.saveBtnState.value
                    ? 'assets/images/jc_yes.webp'
                    : 'assets/images/jc_not.webp'),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '保存',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7C565B),
            ),
          )),
          Positioned(
            right: 48,
            top: 10,
            child: Image.asset(
              'assets/images/qa_img1.png',
              width: 62.w,
              height: 102.h,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
      onTap: () {
        logic.save();
      },
    );
  }

  /// 输入布局
  /// inputType  0:问题 1:选项1 2:选项2 3:选项3 4:选项4
  Widget _buildInputLayout(int inputType) {

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            // 阴影颜色
            color: ColorUtil.color_000000,
            // 扩散程度，越大阴影越粗
            spreadRadius: 0.1,
            // 模糊程度，越大阴影越模糊
            blurRadius: 4,
            // 阴影偏移，x和y方向
            offset: Offset(0, 2.6),
          ),
        ],
      ),
      padding:
          EdgeInsets.only(left: 16.w, right: 16.w, top: 22.h, bottom: 22.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40.h,
              margin: EdgeInsets.only(right: 16.w),
              padding: EdgeInsets.only(left: 12.w, right: 12.w),
              decoration: BoxDecoration(
                  color: ColorUtil.color_F6F6F6,
                  borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                        autofocus: true,
                        controller: state.inputController,
                        focusNode: state.inputFocusNode,
                        textAlign: TextAlign.left,
                        cursorColor: ColorUtil.color_7C565B,
                        style: TextStyle(
                            fontSize: 12.sp, color: ColorUtil.color_6C6058),
                        decoration: InputDecoration(
                          counterText: "",
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(bottom: 6.h),
                        ),
                        inputFormatters: [
                          LengthFormatter(inputType == 0 ? 22 : 14),
                          // FilteringTextInputFormatter.deny(RegExp(TextFieldConstant.emojiRegex))
                        ],
                        onChanged: (value) {
                          state.inputTextLength.value = value.isNotEmpty ? value.characters.length : 0;
                        }),
                  ),
                  SizedBox(
                    width: 8.w,
                  ),
                  Obx(() => Text(
                        '${state.inputTextLength.value}/${inputType == 0 ? 22 : 14}',
                        style: TextStyle(
                            fontSize: 12.sp, color: ColorUtil.color_6C6058),
                      ))
                ],
              ),
            ),
          ),
          GestureDetector(
            child: Obx(() => Image.asset(
              state.inputTextLength.value != 0
                      ? 'assets/images/qa_edit_up_y.png'
                      : 'assets/images/qa_edit_up_n.png',
                  width: 80.w,
                  height: 40.h,
                  fit: BoxFit.fill,
                )),
            onTap: () {
              if (state.inputTextLength.value != 0) {
                logic.up(inputType);
              }
            },
          )
        ],
      ),
    );
  }

  /// 弹出输入布局
  void showInputLayout(int inputType) {
    Get.bottomSheet(_buildInputLayout(inputType)).then((value) {
      state.inputTextLength.value = 0;
      state.inputController.text = '';
    });
  }
}
