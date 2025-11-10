import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import 'alread_month_open_gift_logic.dart';
import 'alread_month_open_gift_state.dart';

/// 满月游戏-拆礼物
class AlreadMonthOpenGiftPage extends StatelessWidget {
  AlreadMonthOpenGiftPage({Key? key}) : super(key: key);

  final AlreadMonthOpenGiftLogic logic = Get.put(AlreadMonthOpenGiftLogic());
  final AlreadMonthOpenGiftState state = Get.find<AlreadMonthOpenGiftLogic>().state;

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
                  _buildTopLayout(),
                  _buildLottie(),
                  _buildBottomBtn()
                ],
              ),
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
              logic.back(false);
            },
          ),
          const Spacer(),
        ],
      ),
    );
  }

  /// 顶部布局
  Widget _buildTopLayout() {
    return Container(
      width: 338.w,
      height: 150.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_month_gift_img.webp'),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '等本大王稍作准备，惊喜马上送到嚯嚯嚯！',
        style: TextStyle(
          color: ColorUtil.color_845D5B,
          fontSize: 15.sp,
        ),
      ),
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
              '拆开mika准备的礼物',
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
        logic.openGift();
      },
    );
  }

  /// Lottie动画
  Widget _buildLottie() {
    return Expanded(
      child: LottieBuilder.asset(
        "assets/lottie/already_month/look_for/data.json",
        controller: state.lookForAnimationController,
      ),
    );
  }
}
