import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import 'meme_theater_logic.dart';
import 'meme_theater_state.dart';

/// 猫meme小剧场
class MemeTheaterPage extends StatelessWidget {
  MemeTheaterPage({Key? key}) : super(key: key);

  final MemeTheaterLogic logic = Get.put(MemeTheaterLogic());
  final MemeTheaterState state = Get.find<MemeTheaterLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/day_qa_bg1.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAppBar(),
                Column(
                  children: [
                    Container(
                      width: 375.w,
                      height: 96.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/meme_bg1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Container(
                      width: 375.w,
                      height: 192.h,
                      padding: EdgeInsets.only(
                          left: 40.w, right: 40.w, top: 12.h, bottom: 12.h),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/meme_bg2.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Obx(() => null != state.gameBean.value
                            ? Image.network(
                                state.gameBean.value!.img!,
                                fit: BoxFit.fill,
                              )
                            : Container()),
                      ),
                    ),
                    Container(
                      width: 375.w,
                      height: 229.h,
                      padding: EdgeInsets.only(top: 2.h),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/meme_bg3.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: _buildOption(),
                    )
                  ],
                ),
                GestureDetector(
                  child: Obx(() => Container(
                        width: 277.w,
                        height: 54.h,
                        margin: EdgeInsets.only(bottom: 50.h),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(state.selectIndex.value == 99
                                ? 'assets/images/meme_btn_n.webp'
                                : 'assets/images/meme_btn_y.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Text(
                          '确认',
                          style: TextStyle(
                              color: ColorUtil.color_7C565B,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700),
                        ),
                      )),
                  onTap: () {
                    logic.onClickSubmit();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// AppBar
  Widget _buildAppBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: state.statusBarHeight.value),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              width: 60.w,
              height: 44.h,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Image.asset(
                'assets/images/appbar_back.png',
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
          Container(
            width: 193.w,
            height: 67.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/meme_title_img.webp'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(
            width: 60.w,
          )
        ],
      ),
    );
  }

  /// 选项
  Widget _buildOption() {
    return Obx(() => null != state.gameBean.value
        ? MediaQuery.removePadding(
            context: Get.context!,
            removeTop: true,
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.gameBean.value!.answers!.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: Column(
                    children: [
                      Obx(() => Container(
                            width: 260.w,
                            height: 40.h,
                            margin: EdgeInsets.only(top: 6.h),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    state.selectIndex.value == index
                                        ? 'assets/images/meme_select_y.webp'
                                        : 'assets/images/meme_select_n.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  logic.getOptionName(index),
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                      color: ColorUtil.color_7C565B),
                                ),
                                SizedBox(width: 10.w),
                                Transform(
                                  transform: Matrix4.identity()
                                    ..translate(20.w)
                                    ..rotateY(pi),
                                  child: LottieBuilder.asset(
                                    "assets/lottie/audio_play/data.json",
                                    repeat: true,
                                    animate: false,
                                    width: 20.w,
                                    height: 20.w,
                                    controller: state.audioPlayControllers[index],
                                  ),
                                ),
                              ],
                            ),
                          ))
                    ],
                  ),
                  onTap: () {
                    logic.onClickOption(index);
                  },
                );
              },
            ),
          )
        : Container());
  }
}
