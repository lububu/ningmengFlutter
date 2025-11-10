import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../constant/ColorUtil.dart';
import '../../dialog/information_constellation_bottom.dart';
import '../../dialog/information_date_bottom.dart';
import '../../dialog/information_input_name_dialog.dart';
import '../../dialog/information_sex_bottom.dart';
import 'information_modify_logic.dart';
import 'information_modify_state.dart';

/// 修改资料弹窗
class InformationModifyPage extends StatelessWidget {
  InformationModifyPage({Key? key}) : super(key: key);

  final InformationModifyLogic logic = Get.put(InformationModifyLogic());
  final InformationModifyState state = Get.find<InformationModifyLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Column(
          children: [
            Container(
              alignment: Alignment.topRight,
              height: 27.h,
              margin: const EdgeInsets.only(top: 16),
            ),
            SizedBox(height: 40.h),
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: 355.w,
                  height: 516.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/login_bg1_new.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Container(
                    margin: EdgeInsets.only(top: 150.h),
                    child: Column(
                      children: [
                        buildNameWidget(),
                        buildSexWidget(),
                        buildShakeAnimationCirthdayWidget(),
                        buildShakeAnimationConstellationWidget(),
                        certificateDate(),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 355.w,
                  height: 137.h,
                  padding: EdgeInsets.only(top: 12.h),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/login_bg1_new_stack.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(44.w),
                          child: Image.network(
                            logic.userCenter.user?.head ?? '',
                            width: 86.w,
                            height: 86.w,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, error, ss) {
                              return Image.asset(
                                logic.userCenter.user?.defaultHead() ??
                                    assetPath("default_head_1.webp"),
                                width: 86.w,
                                height: 86.w,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                        onTap: (){
                          logic.showHeadModify();
                        },
                      )
                    ],
                  ),
                ),
                Positioned(
                  right: 70.w,
                  left: 0,
                  child: GestureDetector(
                    child: Image.asset(
                      'assets/images/ed_head_img.webp',
                      width: 36.w,
                      height: 36.w,
                    ),
                    onTap: (){
                      logic.showHeadModify();
                    },
                  ),
                )
              ],
            ),
            SizedBox(
              height: 25.h,
            ),
            GestureDetector(
              child: Obx(() => Container(
                    width: 300.w,
                    height: 54.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(!state.isUpInformation.value
                            ? 'assets/images/jc_not.webp'
                            : 'assets/images/jc_yes.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      "确认修改",
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: !state.isUpInformation.value
                              ? ColorUtil.color_507C565B
                              : ColorUtil.color_7C565B,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700),
                    ),
                  )),
              onTap: () {
                if (state.isUpInformation.value) {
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
                    logic.saveInformation();
                  }
                }
              },
            ),
            SizedBox(
              height: 20.w,
            ),
            GestureDetector(
              child: Container(
                width: 80.w,
                alignment: Alignment.center,
                color: Colors.transparent,
                padding: const EdgeInsets.only(bottom: 10),
                child: Image.asset(
                  'assets/images/login_dialog_one_close.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ),
              onTap: () {
                Get.back();
              },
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
                        state.isUpInformation.value = true;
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
        margin: const EdgeInsets.only(top: 18, left: 26, right: 26),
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
        Get.bottomSheet(InformationSexBottom(
          defaultSex: state.sex.value,
          onCancel: () {},
          onConfirm: (value) {
            state.sex.value = value;
            state.isUpInformation.value = true;
          },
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
          margin: const EdgeInsets.only(top: 18, left: 26, right: 26),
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
          Get.bottomSheet(InformationDateBottom(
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
              state.isUpInformation.value = true;
              logic.setConstellation();
            },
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
          margin: const EdgeInsets.only(top: 18, left: 26, right: 26),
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
          Get.bottomSheet(InformationConstellationBottom(
            defaultConstellation: state.constellation.value.isEmpty
                ? '水瓶座'
                : state.constellation.value,
            onCancel: () {},
            onConfirm: (value) {
              state.constellation.value = value;
              state.isUpInformation.value = true;
            },
          ));
        },
      ),
    );
  }

  /// 领证日期
  Widget certificateDate() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 18, left: 26, right: 26),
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
              'assets/images/information_receive_new.webp',
              width: 27.w,
              height: 27.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '领证日期',
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7D565B),
                  ),
                  Row(
                    children: [
                      Obx(() => Text(
                            state.receiveDate.value == ''
                                ? '请选择'
                                : state.receiveDate.value,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: state.receiveDate.value == ''
                                  ? ColorUtil.color_C4ACAD
                                  : ColorUtil.color_7D565B,
                              fontWeight: state.receiveDate.value == ''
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
        Get.bottomSheet(InformationDateBottom(
          defaultSelectYear: state.receiveDate.value.isEmpty
              ? '2008'
              : state.receiveDate.value.substring(0, 4),
          defaultSelectMonth: state.receiveDate.value.isEmpty
              ? '01'
              : state.receiveDate.value.substring(5, 7),
          defaultSelectDay: state.receiveDate.value.isEmpty
              ? '01'
              : state.receiveDate.value.substring(8, 10),
          onCancel: () {},
          onConfirm: (value) {
            state.receiveDate.value = value;
            state.isUpInformation.value = true;
          },
        ));
      },
    );
  }
}
