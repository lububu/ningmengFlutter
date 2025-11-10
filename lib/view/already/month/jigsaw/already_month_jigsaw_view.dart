import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../utils/utils.dart';
import 'already_month_jigsaw_logic.dart';
import 'already_month_jigsaw_state.dart';

/// 满月游戏-拼图
class AlreadyMonthJigsawPage extends StatelessWidget {
  AlreadyMonthJigsawPage({Key? key}) : super(key: key);

  final AlreadyMonthJigsawLogic logic = Get.put(AlreadyMonthJigsawLogic());
  final AlreadyMonthJigsawState state =
      Get.find<AlreadyMonthJigsawLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/full_month_jigsaw_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildAppBar(),
                  _buildTopAndJigsawPuzzle(),
                  _buildBottomLayout()
                ],
              ),
              _buildTipFinger(),
              _buildMaskLayout()
            ],
          ),
        ),
      ),
    );
  }

  /// AppBar
  Widget _buildAppBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: state.statusBarHeight.value, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              width: 100.w,
              height: 44.h,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Image.asset(
                'assets/images/appbar_back.png',
              ),
            ),
            onTap: () {
              logic.back();
            },
          ),
        ],
      ),
    );
  }

  /// 顶部和拼图布局
  Widget _buildTopAndJigsawPuzzle() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            Obx(() => Visibility(
                  visible: !state.isStartFix.value,
                  maintainAnimation: true,
                  maintainSize: true,
                  maintainState: true,
                  child: Container(
                    width: 250.w,
                    height: 112.h,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/full_month_jigsaw_img.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      replaceName(
                          '{user_name}，\n我不小心打碎了给你准备的礼物TAT，\n我们一起把它拼好吧，(星星眼)'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 11.sp,
                          color: ColorUtil.color_815C60,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                )),
            Obx(() => Visibility(
                  visible: state.completeFixIndexList.length != 3,
                  maintainAnimation: true,
                  maintainSize: true,
                  maintainState: true,
                  child: Image.asset(
                    'assets/images/full_month_jigsaw_img1.webp',
                    width: 154.w,
                    height: 118.h,
                    fit: BoxFit.fill,
                  ),
                )),
            Container(
              height: 349.h,
            ),
          ],
        ),

        /// 拼图部分
        Obx(() => Positioned(
              top: state.jigsawTopValue.value,
              child: Opacity(
                opacity: state.jigsawOpacityValue.value,
                child: Container(
                  margin: EdgeInsets.only(top: 60.h),
                  width: 340.w,
                  height: 359.h,
                  child: Obx(() => Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Positioned(
                            right: 78.w,
                            bottom: 70.h,
                            child: Image.asset(
                              'assets/images/full_month_jigsaw_pt1.webp',
                              width: 111.w,
                              height: 127.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                          if (!state.completeFixIndexList.contains(0))
                            Positioned(
                              left: 20.w,
                              child: Obx(() => state.isStartFix.value
                                  ? Draggable<int>(
                                      data: 0,
                                      feedback: Image.asset(
                                        'assets/images/full_month_jigsaw_pt2.webp',
                                        width: 81.w,
                                        height: 117.h,
                                        fit: BoxFit.fill,
                                      ),
                                      childWhenDragging: Container(),
                                      child: Image.asset(
                                        'assets/images/full_month_jigsaw_pt2.webp',
                                        width: 81.w,
                                        height: 117.h,
                                        fit: BoxFit.fill,
                                      ),
                                      onDragStarted: () {
                                        logic.onDragStarted(0);
                                      })
                                  : Image.asset(
                                      'assets/images/full_month_jigsaw_pt2.webp',
                                      width: 81.w,
                                      height: 117.h,
                                      fit: BoxFit.fill,
                                    )),
                            ),
                          if (!state.completeFixIndexList.contains(1))
                            Positioned(
                              left: 90.w,
                              child: Obx(() => state.isStartFix.value
                                  ? Draggable<int>(
                                      data: 1,
                                      feedback: Transform.rotate(
                                        angle: 0.0,
                                        child: Image.asset(
                                          'assets/images/full_month_jigsaw_pt3.webp',
                                          width: 125.w,
                                          height: 100.h,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      childWhenDragging: Container(),
                                      child: Transform.rotate(
                                        angle: 0.0,
                                        child: Image.asset(
                                          'assets/images/full_month_jigsaw_pt3.webp',
                                          width: 125.w,
                                          height: 100.h,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      onDragStarted: () {
                                        logic.onDragStarted(1);
                                      })
                                  : Transform.rotate(
                                      angle: 0.0,
                                      child: Image.asset(
                                        'assets/images/full_month_jigsaw_pt3.webp',
                                        width: 125.w,
                                        height: 100.h,
                                        fit: BoxFit.fill,
                                      ),
                                    )),
                            ),
                          Positioned(
                            left: 80.h,
                            bottom: 0,
                            child: Image.asset(
                              'assets/images/full_month_jigsaw_pt4.webp',
                              width: 114.w,
                              height: 170.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Positioned(
                            left: 81.w,
                            bottom: 115.h,
                            child: Image.asset(
                              'assets/images/full_month_jigsaw_pt5.webp',
                              width: 140.w,
                              height: 131.h,
                              fit: BoxFit.fill,
                            ),
                          ),

                          if (!state.completeFixIndexList.contains(2))
                            Positioned(
                              right: 0.w,
                              top: 30.h,
                              child: Obx(() => state.isStartFix.value
                                  ? Draggable<int>(
                                      data: 2,
                                      feedback: Transform.rotate(
                                        angle: 0.0,
                                        child: Image.asset(
                                          'assets/images/full_month_jigsaw_pt6.webp',
                                          width: 141.w,
                                          height: 82.h,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      childWhenDragging: Container(),
                                      child: Transform.rotate(
                                        angle: 0.0,
                                        child: Image.asset(
                                          'assets/images/full_month_jigsaw_pt6.webp',
                                          width: 141.w,
                                          height: 82.h,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      onDragStarted: () {
                                        logic.onDragStarted(2);
                                      })
                                  : Transform.rotate(
                                angle: 0.0,
                                child: Image.asset(
                                  'assets/images/full_month_jigsaw_pt6.webp',
                                  width: 141.w,
                                  height: 82.h,
                                  fit: BoxFit.fill,
                                ),
                              )),
                            ),

                          /// 接收拼图的位置
                          Positioned(
                            left: 78.w,
                            top: 63.h,
                            child: _buildRelItem(
                                0,
                                'assets/images/full_month_jigsaw_pt2.webp',
                                81.w,
                                117.h,
                                0.01),
                          ),

                          Positioned(
                            right: 70.w,
                            top: 97.h,
                            child: _buildRelItem(
                                1,
                                'assets/images/full_month_jigsaw_pt3.webp',
                                125.w,
                                100.h,
                                0.01),
                          ),

                          Positioned(
                            right: 84.w,
                            top: 58.h,
                            child: _buildRelItem(
                                2,
                                'assets/images/full_month_jigsaw_pt6.webp',
                                141.w,
                                82.h,
                                0.01),
                          )
                        ],
                      )),
                ),
              ),
            )),
      ],
    );
  }

  /// 接收拼图
  _buildRelItem(
      int index, String url, double width, double height, double angle) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (data) {
        return data.data == index;
      },
      onAcceptWithDetails: (data) {
        logic.onDragEnded(data.data);
      },
      builder: (context, candidateData, rejectedData) {
        return Opacity(
          opacity: state.completeFixIndexList.contains(index) ? 1 : 0,
          child: Transform.rotate(
            angle: angle,
            child: Image.asset(
              url,
              width: width,
              height: height,
              fit: BoxFit.fill,
            ),
          ),
        );
      },
    );
  }

  /// 底部按钮
  Widget _buildBottomBtn() {
    return GestureDetector(
      child: Stack(
        children: [
          Container(
            width: 190.w,
            height: 52.h,
            alignment: Alignment.center,
            margin: EdgeInsets.only(top: 12.h, bottom: 50.h),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/images/full_month_dialog_left_btn_img.webp'),
                fit: BoxFit.fill, // 完全填充
              ),
            ),
            child: Text(
              '跟Mika一起拼',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7E585C),
            ),
          ),
          Positioned(
            left: 14.w,
            child: Image.asset(
              'assets/images/full_week_dialog_right_btn_img1.webp',
              width: 24.w,
              height: 27.h,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            right: 0.w,
            bottom: 30.h,
            child: Image.asset(
              'assets/images/full_week_dialog_right_btn_img2.webp',
              width: 50.w,
              height: 40.h,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
      onTap: () {
        logic.onClickFix();
      },
    );
  }

  /// 底部提示
  Widget _buildTips() {
    return Container(
      margin: EdgeInsets.only(bottom: 46.h),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            margin: const EdgeInsets.only(left: 38, right: 16, top: 24),
            padding: const EdgeInsets.only(left: 82, right: 28),
            height: 88.h,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(assetPath("egg_page_tip_bg.png")),
                    fit: BoxFit.fill)),
            child: Obx(() => Text(
              state.tipsWord.value,
              style: const TextStyle(
                  fontSize: 12,
                  color: ColorUtil.color_7C565B,
                  fontFamily: FontFamily.jcytFont,
                  fontWeight: FontWeight.w700),
            )),
          ),
          Positioned(
              right: 1,
              top: 0,
              child: Image.asset(assetPath("grow_up_tip_icon1.png"))),
          Container(
            margin: const EdgeInsets.only(left: 12),
            child: Obx(() => Image.asset(state.tipsWord.value == "动动发财的小手！礼物就在眼前！"
                ? assetPath("already_week_wish_mika1.webp")
                : assetPath("already_week_wish_mika2.webp"),
                width: 90.w, height: 118.h)),
          )
        ],
      ),
    );
  }

  /// 提示手指
  Widget _buildTipFinger() {
    return Obx(() => Visibility(
          visible: state.showGuide.value,
          child: Positioned(
            top: 340.h,
            right: 20.w,
            child: AnimatedBuilder(
              animation: state.autoFingerAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: state.autoFingerAnimation.value,
                  child: child,
                );
              },
              child: Image.asset(
                'assets/images/full_week_misuc_finger.webp',
                width: 62.w,
                height: 52.h,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ));
  }

  /// 底部按钮和提示布局
  Widget _buildBottomLayout(){
    return Expanded(
      child: Container(
        alignment: Alignment.bottomCenter,
        child: Obx(() => state.isStartFix.value
            ? Visibility(
          visible: state.tipsWord.value == "动动发财的小手！礼物就在眼前！" ? true : false,
          child: _buildTips(),
        )
            : _buildBottomBtn()),
      ),
    );
  }

  /// 拼图完成后遮罩布局
  Widget _buildMaskLayout(){
    return Obx(() => Visibility(
      visible: state.jigsawOpacityValue.value == 0,
      child: Opacity(
        opacity: state.maskOpacityValue.value,
        child: Container(
          width: double.infinity,
          color: ColorUtil.color_70A0A0A0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  Expanded(child: Container()),
                  AnimatedBuilder(
                    animation: state.rotateAnimationController,
                    builder: (context, child) {
                      final value =
                          state.rotateAnimationController.value;
                      return Transform.rotate(
                        angle: 2 *
                            pi *
                            value, // 将角度范围改为2 * pi，表示360度,
                        child: child,
                      );
                    },
                    child: GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                          assetPath("main_egg_light.png")),
                    ),
                  ),
                  Expanded(child: Container(
                    alignment: Alignment.bottomCenter,
                    child: _buildTips(),
                  )),
                ],
              ),
              Container(
                margin: EdgeInsets.only(top: 80.h),
                child: Image.asset(
                  'assets/images/full_month_jigsaw_img2.webp',
                  width: 180.w,
                  height: 304.h,
                  fit: BoxFit.cover,
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }
}
