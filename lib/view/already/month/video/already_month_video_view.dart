import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../../core/utils/my_toast_util.dart';
import '../../widget/text_scale_animation.dart';
import 'already_month_video_logic.dart';
import 'already_month_video_state.dart';

/// 满月游戏-录像带
class AlreadyMonthVideoPage extends StatelessWidget {
  AlreadyMonthVideoPage({Key? key}) : super(key: key);

  final AlreadyMonthVideoLogic logic = Get.put(AlreadyMonthVideoLogic());
  final AlreadyMonthVideoState state = Get.find<AlreadyMonthVideoLogic>().state;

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
              image: AssetImage('assets/images/full_month_voide_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              Obx(() => Opacity(
                    opacity: state.viewOpacity.value,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        _buildBottomPlay(),
                        _buildTopMask(),
                        _buildProjectionImage()
                      ],
                    ),
                  )),
              _buildAppBar(),
              _buildNextPageButton(),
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
                'assets/images/full_month_back.png',
              ),
            ),
            onTap: () {
              logic.back();
            },
          ),
          const Spacer(),
          GestureDetector(
            child: Image.asset(
              'assets/images/full_month_tg.png',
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

  /// 下一页按钮
  Widget _buildNextPageButton() {
    return Positioned(
      right: 12,
      bottom: 30.h,
      child: GestureDetector(
          child: Obx(() => Opacity(
            opacity: state.nextPageButOpacity.value,
            child: Image.asset(
              'assets/images/full_month_video_next.webp',
              width: 47.w,
              height: 36.h,
              fit: BoxFit.fill,
            ),
          )),
          onTap: () {
            if (state.nextPageButOpacity.value == 1) {
              logic.onClickClose();
            }
          }),
    );
  }

  /// 顶部文案
  Widget _buildTopText() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
          top: state.statusBarHeight.value + 44.h + 35.h,
          left: 30.w,
          right: 30.w,
          bottom: 16.h),
      child: Obx(() => Visibility(
            visible: state.showText.value,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: TextScaleAnimation(
              texts: state.topStrs,
              start: state.textAnimation.value,
              duration: 3000,
              textStyle: TextStyle(
                fontSize: 13.sp,
                color: ColorUtil.color_DBDBDB,
                fontWeight: FontWeight.w700,
              ),
            ),
          )),
    );
  }

  /// 底层播放带
  Widget _buildBottomPlay() {
    return Column(
      children: [
        Visibility(
          visible: false,
          maintainAnimation: true,
          maintainSize: true,
          maintainState: true,
          child: _buildTopText(),
        ),
        SizedBox(
          width: double.infinity,
          height: 244.h,
          child: PageView.builder(
            itemCount: state.footprintList.length,
            controller: state.pageController,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Container(
                    width: 225.w,
                    height: 244.h,
                    padding: EdgeInsets.only(left: 10.w, right: 10.w),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/full_month_voide_img.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            '${state.footprintList[index].img}',
                            width: 204.w,
                            height: 153.h,
                            fit: BoxFit.fill,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        )
      ],
    );
  }

  /// 顶层遮罩
  Widget _buildTopMask() {
    return Column(
      children: [
        // 底部遮罩和文字
        Container(
          color: ColorUtil.color_70A0A0A0,
          child: Column(
            children: [
              _buildTopText(),
              SizedBox(
                height: 46.h,
              )
            ],
          ),
        ),

        // 中间遮罩
        Container(
          width: double.infinity,
          height: 153.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 153.h,
                  color: ColorUtil.color_70A0A0A0,
                ),
              ),
              Container(
                width: 186.w,
                height: 153.h,
                decoration: BoxDecoration(
                  color: ColorUtil.color_10FFC417,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Expanded(
                child: Container(
                  height: 153.h,
                  color: ColorUtil.color_70A0A0A0,
                ),
              )
            ],
          ),
        ),

        // 底部遮罩
        Expanded(
          child: Stack(
            children: [
              Container(
                color: ColorUtil.color_70A0A0A0,
              ),
            ],
          ),
        )
      ],
    );
  }

  /// 投影图片
  Widget _buildProjectionImage(){
    return Positioned(
      top: 300.h,
      child: Container(
        margin: EdgeInsets.only(left: 14.w),
        child: Image.asset(
          'assets/images/full_month_video_light.webp',
          width: 263.w,
          height: 420.h,
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
