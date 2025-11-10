import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../widget/text_scale_animation.dart';
import 'already_month_album_logic.dart';
import 'already_month_album_state.dart';

/// 满月游戏-相册
class AlreadyMonthAlbumPage extends StatelessWidget {
  AlreadyMonthAlbumPage({Key? key}) : super(key: key);

  final AlreadyMonthAlbumLogic logic = Get.put(AlreadyMonthAlbumLogic());
  final AlreadyMonthAlbumState state = Get.find<AlreadyMonthAlbumLogic>().state;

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
              image: AssetImage('assets/images/full_month_album_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  _buildAppBar(),
                  _buildPhotoWall(),
                ],
              ),
              _buildNextPageButton()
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

  /// 构建照片墙
  Widget _buildPhotoWall() {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(bottom: 100.h),
        padding: EdgeInsets.only(top: 60.h, left: 10.w, right: 10.w),
        child: Opacity(
          opacity: 1,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: double.infinity,
                height: 320.h,
                margin: EdgeInsets.only(top: 95.h),
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 100.h,
                      child: Obx(() => Opacity(
                        opacity: state.firstPhotoToCloudOpacity.value,
                        child: Transform.rotate(
                          angle: -0.08,
                          child: Column(
                            children: [
                              Container(
                                width: 145.w,
                                height: 112.h,
                                padding: const EdgeInsets.all(12),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('assets/images/full_month_album_img_bg.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/already_month_album_one_img.webp',
                                  fit: BoxFit.fill,
                                ),
                              )
                            ],
                          ),
                        ),
                      )),
                    ),

                    // 第二张照片
                    Positioned(
                      left: 0,
                      top: 5.h,
                      child: Obx(() => Opacity(
                        opacity: state.photoToSecondCloudOpacity.value,
                        child: Transform.rotate(
                          angle: -0.08,
                          child: Obx(() => state.footprintList.length >= 1 ? Container(
                            width: 145.w,
                            height: 112.h,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/full_month_album_img_bg.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Image.network(
                              '${state.footprintList[0].img}',
                              fit: BoxFit.fill,
                            ),
                          ) : SizedBox(
                            width: 145.w,
                            height: 112.h,
                          )),
                        ),
                      )),
                    ),

                    // 第三张照片
                    Positioned(
                      right: 0,
                      top: 5.h,
                      child: Obx(() => Opacity(
                        opacity: state.photoToSecondCloudOpacity.value,
                        child: Transform.rotate(
                          angle: 0.3,
                          child: Obx(() => state.footprintList.length >= 2 ? Container(
                            width: 145.w,
                            height: 112.h,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/full_month_album_img_bg.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Image.network(
                              '${state.footprintList[1].img}',
                              fit: BoxFit.fill,
                            ),
                          ) : SizedBox(
                            width: 145.w,
                            height: 112.h,
                          )),
                        ),
                      )),
                    ),

                    // 第四张照片
                    Positioned(
                      left: 0,
                      bottom: 40.h,
                      child: Obx(() => Opacity(
                        opacity: state.photoToSecondCloudOpacity.value,
                        child: Transform.rotate(
                          angle: 0.2,
                          child: Obx(() => state.footprintList.length >= 3 ? Container(
                            width: 145.w,
                            height: 112.h,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/full_month_album_img_bg.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Image.network(
                              '${state.footprintList[2].img}',
                              fit: BoxFit.fill,
                            ),
                          ) : SizedBox(
                            width: 145.w,
                            height: 112.h,
                          )),
                        ),
                      )),
                    ),

                    // 第五张照片
                    Positioned(
                      right: 0,
                      bottom: 20.h,
                      child: Obx(() => Opacity(
                        opacity: state.photoToSecondCloudOpacity.value,
                        child: Transform.rotate(
                          angle: -0.3,
                          child: Obx(() => state.footprintList.length >= 4 ? Container(
                            width: 145.w,
                            height: 112.h,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/full_month_album_img_bg.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Image.network(
                              '${state.footprintList[3].img}',
                              fit: BoxFit.fill,
                            ),
                          ) : SizedBox(
                            width: 145.w,
                            height: 112.h,
                          )),
                        ),
                      )),
                    ),
                  ],
                ),
              ),
              Obx(() => _buildCloudText(state.cloudIndex.value)),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建云朵文案布局
  Widget _buildCloudText(int index) {
    Widget page = Container();
    switch (index) {
      case 0:
        page = _buildFirstCloudText();
        break;
      case 1:
        page = _buildSecondCloudText();
        break;
    }
    return page;
  }

  /// 第一个云朵文案
  Widget _buildFirstCloudText() {
    return Positioned(
      bottom: 0,
      child: Container(
        width: 254.w,
        height: 190.h,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/full_ablum_yunduo_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Obx(() => Opacity(
          opacity: state.firstPhotoToCloudOpacity.value,
          child: TextScaleAnimation(
            texts: state.firstCloudStrs,
            start: state.firstCloudTextAnimation.value,
            duration: 2000,
            textStyle: TextStyle(
              fontSize: 13.sp,
              color: ColorUtil.color_815C60,
              fontWeight: FontWeight.w700,
            ),
          ),
        )),
      ),
    );
  }

  /// 第二个云朵文案
  Widget _buildSecondCloudText() {
    return Positioned(
      bottom: 0,
      child: Container(
        width: 254.w,
        height: 190.h,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/full_ablum_yunduo_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Obx(() => Opacity(
          opacity: state.photoToSecondCloudOpacity.value,
          child: TextScaleAnimation(
            texts: state.secondCloudStrs,
            start: state.secondCloudTextAnimation.value,
            duration: 3000,
            textStyle: TextStyle(
              fontSize: 13.sp,
              color: ColorUtil.color_815C60,
              fontWeight: FontWeight.w700,
            ),
          ),
        )),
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
            child: Opacity(
              opacity: 1,
              child: Image.asset(
                'assets/images/full_month_album_next.webp',
                width: 47.w,
                height: 36.h,
                fit: BoxFit.fill,
              ),
            ),
          )),
          onTap: () {
            if (state.nextPageButOpacity.value == 1) {
              logic.onClickClose();
            }
          }),
    );
  }
}
