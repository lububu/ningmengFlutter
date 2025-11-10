import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:vibration/vibration.dart';

import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../core/widget/datetime_picker/date_format.dart';
import '../../../../route/Routes.dart';
import '../../../widgets/audio_record.dart';
import 'already_week_wish_logic.dart';
import 'already_week_wish_state.dart';

/// 满周游戏-许愿
class AlreadyWeekWishPage extends StatelessWidget {
  AlreadyWeekWishPage({Key? key}) : super(key: key);

  final AlreadyWeekWishLogic logic = Get.put(AlreadyWeekWishLogic());
  final AlreadyWeekWishState state = Get.find<AlreadyWeekWishLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/full_week_wish_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Obx(() => Opacity(
                    opacity: state.pageOpacity.value,
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildAppBar(),
                            SizedBox(
                              height: 100.h,
                            ),
                            _buildTopText(),
                            _buildMikaCakeBut()
                          ],
                        ),
                        _buildFlowerAnimation(),
                      ],
                    ),
                  )),
            ),
            _buildAudioSend(),
          ],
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
          Obx(() => Opacity(
                opacity: state.skipOpacity.value != 1
                    ? state.skipOpacity.value
                    : state.isSkip.value == true
                        ? 0
                        : 1,
                child: GestureDetector(
                  child: Image.asset(
                    'assets/images/mh_tg.png',
                    fit: BoxFit.fill,
                  ),
                  onTap: () {
                    logic.skip();
                  },
                ),
              ))
        ],
      ),
    );
  }

  /// 撒花动画
  Widget _buildFlowerAnimation() {
    return Column(
      children: [
        SizedBox(height: state.statusBarHeight.value + 60.h),
        Obx(() => Visibility(
              visible: state.isStartBlow.value,
              child: LottieBuilder.asset(
                "assets/lottie/already_week/sprinkle_flowers/data.json",
                controller: state.sprinkleFlowersAnimationController,
              ),
            ))
      ],
    );
  }

  /// 顶部文案
  Widget _buildTopText() {
    return Obx(() => Visibility(
          visible: !state.isWishComplete.value,
          maintainAnimation: true,
          maintainSize: true,
          maintainState: true,
          child: Image.asset(
            width: 244.w,
            height: 108.h,
            'assets/images/full_week_wish_img1.webp',
            fit: BoxFit.fill,
          ),
        ));
  }

  /// Mika、蛋糕、底部按钮
  Widget _buildMikaCakeBut() {
    return Expanded(
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            /*Obx(() => LottieBuilder.asset(
              state.isWishComplete.value == false
                  ? "assets/lottie/already_week/wish/data.json"
                  : "assets/lottie/already_week/blow/data.json",
              width: 240.w,
              height: 130.h,
              repeat: true,
            ))*/
            Obx(() => state.isBlowComplete.value == false
                ? LottieBuilder.asset(
                    "assets/lottie/already_week/wish/data.json",
                    width: 240.w,
                    height: 130.h,
                    repeat: true,
                  )
                : LottieBuilder.asset(
                    "assets/lottie/already_week/blow/data.json",
                    controller: state.blowAnimationController,
                    width: 240.w,
                    height: 130.h,
                  )),
            Positioned(
              left: 0,
              right: 0,
              top: 110.h,
              child: Obx(() => state.isWishComplete.value == false
                  ? LottieBuilder.asset(
                      "assets/lottie/already_week/combustion/data.json",
                      width: 280.w,
                      height: 340.h,
                      repeat: true,
                    )
                  : LottieBuilder.asset(
                      "assets/lottie/already_week/extinguish/data.json",
                      controller: state.extinguishAnimationController,
                      width: 280.w,
                      height: 340.h,
                    )),
            ),
            Positioned(
              bottom: 16.h,
              child: Obx(() => state.isWishComplete.value == false
                  ? GestureDetector(
                      child: Container(
                        width: 110.w,
                        height: 110.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/geme_make_a_wish_img.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: EdgeInsets.only(left: 4.w),
                        alignment: Alignment.center,
                        child: Text('按住\n许愿',
                            style: TextStyle(
                                fontSize: 18.sp,
                                color: ColorUtil.color_815C60,
                                fontWeight: FontWeight.w700)),
                      ),
                      onPanDown: (_) {
                        logic.startAudioRecord();
                      },
                      onPanUpdate: (detail) async {
                        final cancel = detail.localPosition.dy < -70;
                        if (cancel !=
                            state.audioRecordLogic.cancelAction.value) {
                          state.audioRecordLogic.cancelAction.value = cancel;
                          if (await Vibration.hasVibrator() == true) {
                            Vibration.vibrate(duration: 50);
                          }
                        }
                      },
                      onPanEnd: (_) {
                        logic.stopAudioRecord();
                      },
                    )
                  : GestureDetector(
                      child: Container(
                        width: 110.w,
                        height: 110.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/geme_make_a_wish_img.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: EdgeInsets.only(left: 4.w),
                        alignment: Alignment.center,
                        child: Text('撒花',
                            style: TextStyle(
                                fontSize: 18.sp,
                                color: ColorUtil.color_815C60,
                                fontWeight: FontWeight.w700)),
                      ),
                      onTap: () {
                        logic.sprinkleFlowers();
                      },
                    )),
            )
          ],
        ),
      ),
    );
  }

  /// 语音发送
  Widget _buildAudioSend() {
    return Obx(() {
      return state.showAudioRecord.value
          ? AudioRecordWidget(
              logic: state.audioRecordLogic,
            )
          : const SizedBox();
    });
  }
}
