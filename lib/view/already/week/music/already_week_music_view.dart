import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../../core/widget/appbar/my_appbar.dart';

import '../../../../route/Routes.dart';
import '../../widget/text_scale_animation.dart';
import 'already_week_music_logic.dart';
import 'already_week_music_state.dart';

/// 满周游戏-播放器
class AlreadyWeekMusicPage extends StatelessWidget {
  AlreadyWeekMusicPage({Key? key}) : super(key: key);

  final AlreadyWeekMusicLogic logic = Get.put(AlreadyWeekMusicLogic());
  final AlreadyWeekMusicState state = Get.find<AlreadyWeekMusicLogic>().state;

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
              image: AssetImage('assets/images/full_week_misuc_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: MyAppBar(
                  context,
                  false,
                  title: '',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                  onLeftClick: () {
                    logic.back();
                  },
                ),
              ),
              GetBuilder<AlreadyWeekMusicLogic>(
                builder: (_) {
                  return AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut,
                    bottom: logic.containerPosition,
                    left: (MediaQuery.of(context).size.width - 348.w) / 2,
                    child: Container(
                      width: 348.w,
                      height: 660.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/full_week_misuc_btm_bg.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              _buildTopText(),
                              _buildRecord(),
                              _buildProgressBar(),
                              _buildOperationButton()
                            ],
                          ),
                          _buildNeedle(),
                          _buildTipFinger()
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 顶部文案
  Widget _buildTopText() {
    return Container(
      width: double.infinity,
      margin:
          EdgeInsets.only(top: 114.h, left: 30.w, right: 30.w, bottom: 16.h),
      child: Obx(() => Visibility(
            visible: state.showText.value,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: TextScaleAnimation(
              texts: state.topStrs,
              start: state.textAnimation.value,
              duration: 3000,
            ),
          )),
    );
  }

  /// 唱片
  Widget _buildRecord() {
    return Obx(() => Transform.rotate(
          angle: logic.state.recordRotation.value,
          child: Image.asset(
            'assets/images/full_week_misuc_record.webp',
            width: 227.w,
            height: 227.w,
            fit: BoxFit.fill,
          ),
        ));
  }

  /// 唱针
  Widget _buildNeedle() {
    return Positioned(
      right: 40.w,
      top: 160.h,
      child: Stack(
        children: [
          Container(
            width: 110.w,
            height: 100.h,
            child: Stack(
              children: [
                Transform.rotate(
                  angle: logic.getNeedleRotation(),
                  alignment: Alignment.bottomRight, // 旋转中心设置为右下角
                  child: Image.asset(
                    'assets/images/full_week_misuc_needle.webp',
                    width: 98.w,
                    height: 84.h,
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
          ),
          // 星星
          Positioned(
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/full_week_misuc_star.webp',
              width: 40.w,
              height: 38.h,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }

  /// 进度条
  Widget _buildProgressBar() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(top: 2.h, left: 34.w, right: 34.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(
                'assets/images/full_week_misuc_heart.webp',
                width: 25.w,
                height: 23.h,
                fit: BoxFit.fill,
              )
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 30.h,
          margin: EdgeInsets.only(left: 34.w, right: 34.w),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // 背景
                          Container(
                            margin: EdgeInsets.only(top: 6.h, left: 6.w),
                            child: Image.asset(
                              'assets/images/full_week_misuc_jd_bg.webp',
                              width: 278.w,
                              height: 11.h,
                              fit: BoxFit.fill,
                            ),
                          ),

                          // 进度（左到右）
                          Container(
                              height: 6.h,
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.only(top: 6.h),
                              child: Obx(() => FractionallySizedBox(
                                    widthFactor: state.progress.value,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        'assets/images/full_week_misuc_progress.webp',
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ))),
                        ],
                      )
                    ],
                  ),

                  // 进度浮动图片(星)
                  Obx(() => Positioned(
                        left: state.progress.value * 258.w,
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/images/full_week_misuc_star1.webp',
                              width: 32.w,
                              height: 30.w,
                            )
                          ],
                        ),
                      ))
                ],
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(top: 2.h, left: 34.w, right: 34.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => Text(
                    '00:${state.currentTime.value.toString().padLeft(2, '0')}',
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B),
                  )),
              Text(
                '00:05',
                style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 操作按钮
  Widget _buildOperationButton() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16.h, left: 34.w, right: 34.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/full_week_misuc_btn_1.webp',
            width: 45.w,
            height: 45.w,
          ),
          Image.asset(
            'assets/images/full_week_misuc_btn_2.webp',
            width: 45.w,
            height: 45.w,
          ),
          Obx(() => GestureDetector(
            child: Image.asset(
              state.isStartAnimation.value == false
                  ? 'assets/images/full_week_misuc_btn_3_ks.webp'
                  : 'assets/images/full_week_misuc_btn_3_tz.webp',
              width: 54.w,
              height: 54.w,
            ),
            onTap: () {
              logic.startPlayAnimation();
            },
          )),
          Image.asset(
            'assets/images/full_week_misuc_btn_4.webp',
            width: 45.w,
            height: 45.w,
          ),
          Image.asset(
            'assets/images/full_week_misuc_btn_5.webp',
            width: 45.w,
            height: 45.w,
          )
        ],
      ),
    );
  }

  /// 提示手指
  Widget _buildTipFinger() {
    return Obx(() => Visibility(
      visible: state.isFingerShow.value,
      child: Positioned(
          bottom: 0,
          left: 150.w,
          child: GestureDetector(
            child: LottieBuilder.asset(
              controller: state.fingerAnimationController,
              "assets/lottie/already_week/finger/data.json",
              width: 94.w,
              height: 84.h,
              repeat: false,
            ),
            onTap: (){
              logic.startPlayAnimation();
            },
          )
      ),
    ));
  }
}
