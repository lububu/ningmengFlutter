import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../widget/text_scale_animation.dart';
import 'already_month_photo_logic.dart';
import 'already_month_photo_state.dart';

/// 满月游戏-照片墙
class AlreadyMonthPhotoPage extends StatelessWidget {
  AlreadyMonthPhotoPage({Key? key}) : super(key: key);

  final AlreadyMonthPhotoLogic logic = Get.put(AlreadyMonthPhotoLogic());
  final AlreadyMonthPhotoState state = Get.find<AlreadyMonthPhotoLogic>().state;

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
              image: AssetImage('assets/images/full_month_photo_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildAppBar(),
              _buildTextLayout(),
              _buildBottomButton()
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
          const Spacer(),
          GestureDetector(
            child: Image.asset(
              'assets/images/mh_tg.png',
              fit: BoxFit.fill,
            ),
            onTap: () {
              logic.onClickClose();
            },
          )
        ],
      ),
    );
  }

  /// 文案布局
  Widget _buildTextLayout() {
    return Obx(() => Opacity(
      opacity: state.peachHeartOpacity.value,
      child: Container(
        width: 230.w,
        height: 200.h,
        margin: EdgeInsets.only(top: 40.h),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/full_month_photo_tx_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: TextScaleAnimation(
          texts: state.peachHeartStrs,
          start: state.startPeachHeartAnimation.value,
          duration: 3000,
          textStyle: TextStyle(
            fontSize: 13.sp,
            color: ColorUtil.color_815C60,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ));
  }

  /// 底部按钮
  Widget _buildBottomButton() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            child: Container(
              width: 110.w,
              height: 110.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/geme_make_a_wish_img.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              padding: EdgeInsets.only(left: 4.w),
              alignment: Alignment.center,
              child: Text('永久\n保存',
                  style: TextStyle(
                      fontSize: 18.sp,
                      color: ColorUtil.color_815C60,
                      fontWeight: FontWeight.w700
                  )),
            ),
            onTap: (){
              logic.onClickClose();
            },
          ),
          SizedBox(height: 20.h,)
        ],
      ),
    );
  }
}
