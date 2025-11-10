import 'package:dio/dio.dart';
import 'package:drawing_animation/drawing_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../utils/text_input_limit.dart';
import '../../widget/preview_painter.dart';
import 'what_the_doodle_answer_logic.dart';
import 'what_the_doodle_answer_state.dart';

/// 你画我猜-答题
class WhatTheDoodleAnswerPage extends StatelessWidget {
  WhatTheDoodleAnswerPage({Key? key}) : super(key: key);

  final WhatTheDoodleAnswerLogic logic = Get.put(WhatTheDoodleAnswerLogic());
  final WhatTheDoodleAnswerState state =
      Get.find<WhatTheDoodleAnswerLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/gird_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Column(
            children: [
              MyAppBar(
                context,
                false,
                titleImg: 'assets/images/tacit_appbar_draw_img.png',
                rightType: 2,
                paddingTop: MediaQuery.of(context).padding.top,
              ),
              Obx(() => state.pictureQuestions.length > 1
                  ? Text(
                  '${state.currentQuestionIndex.value}/${state.pictureQuestions.length}',
                  style: TextStyle(
                      fontSize: 13.sp,
                      color: ColorUtil.color_845D5B,
                      fontWeight: FontWeight.w700))
                  : const SizedBox()),
              topTitleWidget(),
              buildShowPaintingTopic(),
              buildAnswerButton(),
            ],
          )
        ],
      ),
    );
  }

  /// 顶部标题文案
  Widget topTitleWidget() {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          width: 310.w,
          height: 92.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/wtd_set_img1.png'),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.only(bottom: 12.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() => Text(
                    state.pictureQuestions.isNotEmpty
                        ? '提示：${state.pictureQuestions[state.currentQuestionIndex.value - 1].title}'
                        : '',
                    style: TextStyle(
                        fontSize: 15.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700),
                  )),
              SizedBox(
                height: 4.h,
              ),
              Obx(() => Text(
                    state.pictureQuestions.isNotEmpty
                        ? '${state.pictureQuestions[state.currentQuestionIndex.value - 1].question!.length}个字'
                        : '',
                    style: TextStyle(
                        fontSize: 11.sp, color: ColorUtil.color_C19B88),
                  ))
            ],
          ),
        ),
        Image.asset('assets/images/wtd_set_img2.png')
      ],
    );
  }

  /// 绘画题目展示
  Widget buildShowPaintingTopic() {
    return Expanded(
      child: SingleChildScrollView(
        child: Container(
          height: 544.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/wtd_set_img3.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              // 题目
              Expanded(
                child: Container(
                  width: 284.w,
                  height: 284.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FAFAFA,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  margin: EdgeInsets.only(
                      left: 40.w, right: 40.w, top: 72.h, bottom: 8.h),
                  child: Obx(() => state.paths.isNotEmpty
                      ? ClipRect(
                    child: Transform.scale(
                      scale: 0.75,
                      child: Container(
                        width: 284.w,
                        height: 284.h,
                        alignment: Alignment.center,
                        child: AnimatedDrawing.paths(
                          debug: DebugOptions(
                              showViewPort: false, showBoundingBox: false),
                          state.paths,
                          paints: state.paints,
                          controller: state.drawingController,
                          lineAnimation: LineAnimation.oneByOne,
                          width: 226.w,
                          height: 174.h,
                        ),
                      ),
                    ),
                  )
                      : const SizedBox()),
                ),
              ),
              // 提醒
              GestureDetector(
                onTap: () {
                  logic.onClickHint();
                }.myThrottle(milliseconds: 3000),
                child: Container(
                  width: double.infinity,
                  height: 90.h,
                  margin: EdgeInsets.only(left: 30.w, right: 30.w, bottom: 140.h),
                  child: Column(
                    children: [
                      Container(
                          width: double.infinity,
                          height: 1.h,
                          color: ColorUtil.color_E4EAE9,
                          margin: EdgeInsets.only(
                            left: 12.w,
                            right: 18.w,
                          )),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 12.w, right: 18.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 175.w,
                                height: 74.h,
                                alignment: Alignment.center,
                                padding: const EdgeInsets.only(right: 6),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/wtd_answer_tip_bg.png'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: Text(
                                  '贿赂我，给你小抄',
                                  style: TextStyle(
                                      fontSize: 15.sp,
                                      color: ColorUtil.color_845D5B,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                              Image.asset(logic.getMikaImg())
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// 回答按钮
  Widget buildAnswerButton() {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.inpuShakeAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: Container(
        margin: const EdgeInsets.only(left: 48, right: 48, bottom: 20),
        child: Column(
          children: [
            GestureDetector(
              child: Container(
                width: double.infinity,
                height: 56.h,
                margin: const EdgeInsets.only(bottom: 4),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/jc_yes.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '输入答案',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
              onTap: () {
                showInputLayout();
              },
            ),
            Obx(() => Text(
                  '剩余${state.chance.value}次机会',
                  style:
                      TextStyle(fontSize: 11.sp, color: ColorUtil.color_7C565B),
                ))
          ],
        ),
      ),
    );
  }

  /// 输入布局
  Widget _buildInputLayout() {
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
                        inputFormatters: [LengthFormatter(8)],
                        onChanged: (value) {
                          state.inputTextLength.value =
                              value.isNotEmpty ? value.characters.length : 0;
                        }),
                  ),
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
                logic.inputAnswer();
                Get.back();
              }
            }.myThrottle(milliseconds: 3000),
          )
        ],
      ),
    );
  }

  /// 弹出输入布局
  void showInputLayout() {
    Get.bottomSheet(_buildInputLayout()).then((value) {
      state.inputTextLength.value = 0;
      state.inputController.text = '';
    });
  }
}
