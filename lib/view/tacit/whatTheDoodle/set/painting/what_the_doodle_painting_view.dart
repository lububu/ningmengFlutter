import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/view/tacit/whatTheDoodle/set/painting/widget/drawing_path.dart';

import '../../../../../constant/ColorUtil.dart';
import '../../../../../core/widget/appbar/my_appbar.dart';
import '../../../../../route/Routes.dart';
import 'what_the_doodle_painting_logic.dart';
import 'what_the_doodle_painting_state.dart';

/// 你画我猜-出题-绘画
class WhatTheDoodlePaintingPage extends StatelessWidget {
  WhatTheDoodlePaintingPage({Key? key}) : super(key: key);

  final WhatTheDoodlePaintingLogic logic =
      Get.put(WhatTheDoodlePaintingLogic());
  final WhatTheDoodlePaintingState state =
      Get.find<WhatTheDoodlePaintingLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: WillPopScope(
          child: Stack(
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
                    onLeftClick: () {
                      logic.onBack();
                    },
                  ),
                  Obx(() => state.pictureQuestions.length > 1 ? Text('${state.currentQuestionIndex.value}/${state.pictureQuestions.length}',style: TextStyle(
                      fontSize: 13.sp,
                      color: ColorUtil.color_845D5B,
                      fontWeight: FontWeight.w700)) : const SizedBox()),
                  topTitleWidget(),
                  buildPainting(),
                  buildPaintingFinishedButton(),
                ],
              )
            ],
          ),
          onWillPop: () async {
            logic.onBack();
            return false;
          }),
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
                    '${state.pictureQuestions[state.currentQuestionIndex.value - 1].question}',
                    style: TextStyle(
                        fontSize: 15.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700),
                  )),
              SizedBox(
                height: 4.h,
              ),
              Obx(() => Text(
                    '提示：${state.pictureQuestions[state.currentQuestionIndex.value - 1].title}',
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

  /// 绘画
  Widget buildPainting() {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/wtd_set_img3.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [buildPaintingArea(), buildPaintingOperationArea()],
        ),
      ),
    );
  }

  /// 绘画区域
  Widget buildPaintingArea() {
    /*return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: 40.w, right: 40.w, top: 72.h),
      ),
    );*/
    return ValueListenableBuilder(
      valueListenable: logic.repaintNotifier,
      builder: (context, value, child) {
        // 在构建时更新绘画区域的实际尺寸
        state.paintingAreaWidth = 284.w;
        state.paintingAreaHeight = 284.h;
        return Expanded(
          child: Container(
            width: 284.w,
            margin: EdgeInsets.only(top: 80.h, bottom: 4.h),
            child: ClipRect(
              child: GestureDetector(
                onPanStart: logic.onPanStart,
                onPanUpdate: logic.onPanUpdate,
                onPanEnd: logic.onPanEnd,
                child: CustomPaint(
                  painter: DrawingPath(
                    operations: state.undoStack.toList(),
                  ),
                  size: Size(284.w, 284.h),
                  child: Container(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// 绘画操作区域
  Widget buildPaintingOperationArea() {
    return Container(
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
              margin: EdgeInsets.only(top: 10.h, left: 12.w, right: 18.w),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // 选择颜色
                          GestureDetector(
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Obx(() => Container(
                                      width: 26.w,
                                      height: 26.h,
                                      margin: EdgeInsets.only(bottom: 4.h),
                                      decoration: state.currentType.value == 0
                                          ? const BoxDecoration(
                                              color: ColorUtil.color_D6D6D6,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(15)),
                                            )
                                          : BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(15)),
                                              border: Border.all(
                                                color: ColorUtil.color_D6D6D6,
                                                width: 2, // 边框宽度
                                              ),
                                            ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                              'assets/images/wtd_painting_color.png')
                                        ],
                                      ),
                                    )),
                                Obx(() => Container(
                                      width: 13.w,
                                      height: 13.h,
                                      decoration: BoxDecoration(
                                        color: Color(state.currentColor.value),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(15)),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2, // 边框宽度
                                        ),
                                      ),
                                    ))
                              ],
                            ),
                            onTap: () {
                              logic.switchOption(0);
                            },
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          // 选择粗细
                          GestureDetector(
                            child: Stack(
                              children: [
                                Obx(() => Container(
                                      width: 26.w,
                                      height: 26.h,
                                      margin: EdgeInsets.only(
                                          bottom: 4.h, right: 4.h),
                                      decoration: state.currentType.value == 0
                                          ? BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(15)),
                                              border: Border.all(
                                                color: ColorUtil.color_D6D6D6,
                                                width: 2, // 边框宽度
                                              ),
                                            )
                                          : const BoxDecoration(
                                              color: ColorUtil.color_D6D6D6,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(15)),
                                            ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                              'assets/images/wtd_painting_size.png')
                                        ],
                                      ),
                                    )),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 16.w,
                                    height: 16.h,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: ColorUtil.color_FFF2DD,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(15)),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2, // 边框宽度
                                      ),
                                    ),
                                    child: Obx(() => Text(
                                          '${state.currentSizeIndex.value}',
                                          style: TextStyle(
                                              fontSize: 10.sp,
                                              color: ColorUtil.color_7C565B),
                                        )),
                                  ),
                                )
                              ],
                            ),
                            onTap: () {
                              logic.switchOption(1);
                            },
                          )
                        ],
                      ),
                      Row(
                        children: [
                          // 清空
                          GestureDetector(
                            child: Obx(() => Container(
                                  width: 54.w,
                                  height: 26.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: state.undoStack.isNotEmpty &&
                                              state.undoStack.last.isClear ==
                                                  false
                                          ? const AssetImage(
                                              'assets/images/wtd_painting_qk_y.png')
                                          : const AssetImage(
                                              'assets/images/wtd_painting_qk_n.png'),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                )),
                            onTap: () {
                              logic.clear();
                            },
                          ),
                          SizedBox(
                            width: 6.w,
                          ),
                          // 返回上一步
                          GestureDetector(
                            child: Obx(() => Container(
                                  width: 54.w,
                                  height: 26.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: state.undoStack.isNotEmpty
                                          ? const AssetImage(
                                              'assets/images/wtd_painting_fh_y.png')
                                          : const AssetImage(
                                              'assets/images/wtd_painting_fh_n.png'),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                )),
                            onTap: () {
                              logic.previousStep();
                            },
                          ),
                          SizedBox(
                            width: 6.w,
                          ),
                          // 撤销返回
                          GestureDetector(
                            child: Obx(() => Container(
                                  width: 54.w,
                                  height: 26.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: state.redoStack.isNotEmpty
                                          ? const AssetImage(
                                              'assets/images/wtd_painting_cx_y.png')
                                          : const AssetImage(
                                              'assets/images/wtd_painting_cx_n.png'),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                )),
                            onTap: () {
                              logic.revoke();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                  Obx(() => state.currentType.value == 0
                      ? buildSelectColor()
                      : buildSelectSize())
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 选择颜色
  Widget buildSelectColor() {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: state.penColors.length,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 9,
          crossAxisSpacing: 2,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Color(state.penColors.value[index].color!),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    border: Border.all(
                      color: index == 8 ? Colors.black : Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
                Obx(() => Visibility(
                      visible: state.penColors.value[index].isSelect!,
                      child: Container(
                        margin: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                            color: index != 8
                                ? Color(state.penColors.value[index].color!)
                                : const Color(0XFFD6D6D6), // 边框颜色
                            width: 1, // 边框宽度
                          ),
                          borderRadius: BorderRadius.circular(15), // 圆角
                        ),
                      ),
                    )),
                Obx(() => Visibility(
                      visible: state.penColors.value[index].isSelect!,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                            color: index != 8
                                ? Color(state.penColors.value[index].color!)
                                    .withOpacity(0.5)
                                : const Color(0XFFD6D6D6), // 边框颜色
                            width: 2, // 边框宽度
                          ),
                          borderRadius: BorderRadius.circular(15), // 圆角
                        ),
                      ),
                    ))
              ],
            ),
            onTap: () {
              logic.selectColor(index);
            },
          );
        },
      ),
    );
  }

  /// 选择粗细
  Widget buildSelectSize() {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: state.penSizes.length,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          crossAxisSpacing: 20,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Container(
              color: Colors.transparent,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: state.penSizes.value[index].size!.w,
                    height: state.penSizes.value[index].size!.h,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_444444,
                      borderRadius: const BorderRadius.all(Radius.circular(15)),
                      border: Border.all(
                        color: index == 8
                            ? ColorUtil.color_444444
                            : Colors.transparent,
                        width: 1,
                      ),
                    ),
                  ),
                  Obx(() => Visibility(
                        visible: state.penSizes.value[index].isSelect!,
                        child: Container(
                          margin: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                              color: ColorUtil.color_444444,
                              width: 1, // 边框宽度
                            ),
                            borderRadius: BorderRadius.circular(15), // 圆角
                          ),
                        ),
                      )),
                ],
              ),
            ),
            onTap: () {
              logic.selectSize(index);
            },
          );
        },
      ),
    );
  }

  /// 绘画完毕按钮
  Widget buildPaintingFinishedButton() {
    return GestureDetector(
      child: Obx(() => Container(
            width: double.infinity,
            height: 56.h,
            margin: const EdgeInsets.only(left: 48, right: 48, bottom: 20),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/jc_yes.webp'),
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(
                    Colors.white.withOpacity(state.undoStack.isNotEmpty &&
                            state.undoStack.last.isClear == false
                        ? 1.0
                        : 0.7),
                    BlendMode.modulate),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '画好啦',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7C565B.withOpacity(
                      state.undoStack.isNotEmpty &&
                              state.undoStack.last.isClear == false
                          ? 1.0
                          : 0.7)),
            ),
          )),
      onTap: () {
        logic.commit();
      },
    );
  }
}
