import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../constant/ColorUtil.dart';
import '../../dialog/information_constellation_bottom.dart';
import '../../dialog/information_date_bottom.dart';
import '../../dialog/information_input_name_dialog.dart';
import '../../dialog/information_sex_bottom.dart';
import '../../route/Routes.dart';
import '../../utils/Analytics.dart';
import 'information_logic.dart';
import 'information_state.dart';

/// 填写资料页
class InformationPage extends StatelessWidget {
  InformationPage({Key? key}) : super(key: key);

  final InformationLogic logic = Get.put(InformationLogic());
  final InformationState state = Get.find<InformationLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          alignment: Alignment.topRight,
                          height: 27.h,
                          margin: EdgeInsets.only(top: state.statusBarHeight.value + 16),
                          child: Visibility(
                            visible: Platform.isIOS,
                            child: GestureDetector(
                              child: Image.asset(
                                'assets/images/information_tg.webp',
                                width: 54.w,
                                height: 26.w,
                              ),
                              onTap: () {
                                Get.back();
                                Get.offNamed(Routes.home);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/zl_left.webp',
                              width: 20.w,
                              height: 15.w,
                            ),
                            SizedBox(width: 20.h),
                            Text(
                              'Mika我呀，批准你加入啦',
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700),
                            ),
                            SizedBox(width: 20.h),
                            Image.asset(
                              'assets/images/zl_right.webp',
                              width: 20.w,
                              height: 15.w,
                            )
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          '闺闺加载中，99%',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_908585,
                          ),
                        ),
                        SizedBox(height: 26.h),
                        Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 112.w,
                                  height: 120.h,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('assets/images/login_img1.webp'),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/login_img3.webp',
                                          width: 92.w,
                                          height: 92.w,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Image.asset(
                                  'assets/images/login_img2.webp',
                                  width: 37.w,
                                  height: 39.w,
                                )
                              ],
                            ),
                            Container(
                              width: 340.w,
                              height: 410.h,
                              margin: const EdgeInsets.only(top: 64),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('assets/images/login_bg1.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Container(
                                margin: const EdgeInsets.only(top: 100),
                                child: Column(
                                  children: [
                                    buildNameWidget(),
                                    buildSexWidget(),
                                    buildShakeAnimationCirthdayWidget(),
                                    buildShakeAnimationConstellationWidget(),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            Positioned(
              bottom: 30.h,
              child: GestureDetector(
                child: Obx(() => Image.asset(
                  width: 255.w,
                  height: 54.h,
                  fit: BoxFit.fill,
                  state.name.value.isNotEmpty &&
                      state.sex.value.isNotEmpty &&
                      state.birthday.value.isNotEmpty &&
                      state.constellation.value.isNotEmpty
                      ? 'assets/images/zl_btn_y.webp'
                      : 'assets/images/zl_btn.webp',
                )),
                onTap: () {
                  if (state.birthday.value.isEmpty) {
                    state.birthdayAnimationController.start();
                  }
                  if (state.constellation.value.isEmpty) {
                    state.constellationAnimationController.start();
                  }
                  if (state.name.value.isNotEmpty &&
                      state.sex.value.isNotEmpty &&
                      state.birthday.value.isNotEmpty &&
                      state.constellation.value.isNotEmpty) {
                    ssReportSSEEvent("data_suc");
                    logic.saveInformation();
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 昵称
  Widget buildNameWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(left: 26, right: 26),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/zl_item_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 19.w),
            Image.asset(
              'assets/images/information_name.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '昵称',
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7D565B),
                  ),
                  Row(
                    children: [
                      Obx(() => Text(
                            state.name.value,
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorUtil.color_7D565B),
                          )),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        showDialog(
            context: Get.context!,
            barrierDismissible: true,
            builder: (_) {
              return Scaffold(
                backgroundColor: Colors.transparent,
                body: Center(
                  child: SingleChildScrollView(
                    child: InformationInputNameDialog(
                      defaultName: state.name.value,
                      onConfirm: (value) {
                        state.name.value = value;
                      },
                    ),
                  ),
                ),
              );
            });
      },
    );
  }

  /// 抖动性别
  Widget buildSexWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 22, left: 26, right: 26),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/zl_item_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 19.w),
            Image.asset(
              'assets/images/information_sex.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '性别',
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7D565B),
                  ),
                  Row(
                    children: [
                      Obx(() => Text(
                            state.sex.value,
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorUtil.color_7D565B),
                          )),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        Get.bottomSheet(
            enableDrag: false,
            /*backgroundColor: ColorUtil.color_FEF4F9,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),*/
            PopScope(
              canPop: false,
              child: InformationSexBottom(
                defaultSex: state.sex.value,
                onCancel: () {},
                onConfirm: (value) {
                  state.sex.value = value;
                },
              ),
            ));
      },
    );
  }

  /// 抖动生日
  ShakeAnimationWidget buildShakeAnimationCirthdayWidget() {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.birthdayAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: GestureDetector(
        child: Container(
          height: 52.h,
          margin: const EdgeInsets.only(top: 22, left: 26, right: 26),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/zl_item_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 19.w),
              Image.asset(
                'assets/images/information_birthday.webp',
                width: 24.w,
                height: 24.w,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '生日',
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7D565B),
                    ),
                    Row(
                      children: [
                        Obx(() => Text(
                              state.birthday.value == ''
                                  ? '请选择'
                                  : state.birthday.value,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: state.birthday.value == ''
                                    ? ColorUtil.color_C4ACAD
                                    : ColorUtil.color_7D565B,
                                fontWeight: state.birthday.value == ''
                                    ? FontWeight.normal
                                    : FontWeight.w700,
                              ),
                            )),
                        SizedBox(width: 4.w),
                        Image.asset(
                          'assets/images/information_right_img.webp',
                          width: 7.w,
                          height: 12.w,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(width: 8.w),
            ],
          ),
        ),
        onTap: () {
          Get.bottomSheet(
              enableDrag: false,
              /*backgroundColor: ColorUtil.color_FEF4F9,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),*/
              PopScope(
                canPop: false,
                child: InformationDateBottom(
                  defaultSelectYear: state.birthday.value.isEmpty
                      ? '2008'
                      : state.birthday.value.substring(0, 4),
                  defaultSelectMonth: state.birthday.value.isEmpty
                      ? '01'
                      : state.birthday.value.substring(5, 7),
                  defaultSelectDay: state.birthday.value.isEmpty
                      ? '01'
                      : state.birthday.value.substring(8, 10),
                  onCancel: () {},
                  onConfirm: (value) {
                    state.birthday.value = value;
                    logic.setConstellation();
                  },
                ),
              ));
        },
      ),
    );
  }

  /// 抖动星座
  ShakeAnimationWidget buildShakeAnimationConstellationWidget() {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.constellationAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: GestureDetector(
        child: Container(
          height: 52.h,
          margin: const EdgeInsets.only(top: 22, left: 26, right: 26),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/zl_item_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 19.w),
              Image.asset(
                'assets/images/information_constellation.webp',
                width: 24.w,
                height: 24.w,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '星座',
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7D565B),
                    ),
                    Row(
                      children: [
                        Obx(() => Text(
                              state.constellation.value == ''
                                  ? '请选择'
                                  : state.constellation.value,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: state.constellation.value == ''
                                    ? ColorUtil.color_C4ACAD
                                    : ColorUtil.color_7D565B,
                                fontWeight: state.constellation.value == ''
                                    ? FontWeight.normal
                                    : FontWeight.w700,
                              ),
                            )),
                        SizedBox(width: 4.w),
                        Image.asset(
                          'assets/images/information_right_img.webp',
                          width: 7.w,
                          height: 12.w,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(width: 8.w),
            ],
          ),
        ),
        onTap: () {
          Get.bottomSheet(
              enableDrag: false,
              /*backgroundColor: ColorUtil.color_FEF4F9,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),*/
              PopScope(
                canPop: false,
                child: InformationConstellationBottom(
                  defaultConstellation: state.constellation.value.isEmpty
                      ? '水瓶座'
                      : state.constellation.value,
                  onCancel: () {},
                  onConfirm: (value) {
                    state.constellation.value = value;
                  },
                ),
              ));
        },
      ),
    );
  }
}
