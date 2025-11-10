import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/widget/appbar/my_appbar.dart';
import '../../widget/text_scale_animation.dart';
import 'already_month_music_logic.dart';
import 'already_month_music_state.dart';

/// 满月游戏-播放器
class AlreadyMonthMusicPage extends StatelessWidget {
  AlreadyMonthMusicPage({Key? key}) : super(key: key);

  final AlreadyMonthMusicLogic logic = Get.put(AlreadyMonthMusicLogic());
  final AlreadyMonthMusicState state = Get.find<AlreadyMonthMusicLogic>().state;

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
              image: AssetImage('assets/images/full_month_misuc_bg.webp'),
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
                  onLeftClick: (){
                    logic.back();
                  },
                ),
              ),
              GetBuilder<AlreadyMonthMusicLogic>(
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
                              'assets/images/full_month_misuc_btm_bg.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildTopText(),
                              _buildMusicNoteAnimation(),
                              _buildOperationButton()
                            ],
                          ),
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
      margin: EdgeInsets.only(top: 134.h, left: 30.w, right: 30.w, bottom: 16.h),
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

  /// 音符动画
  Widget _buildMusicNoteAnimation(){
    return Expanded(
      child: SizedBox(
        width: double.infinity,
        child: LottieBuilder.asset(
          controller: state.musicalNoteAnimationController,
          "assets/lottie/already_month/musical_note/data.json",
          repeat: false,
        ),
      ),
    );
  }

  /// 操作按钮
  Widget _buildOperationButton(){
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 27.h),
      child: Obx(() => GestureDetector(
        child: Image.asset(
          state.isStartPlay.value == false ? 'assets/images/full_month_misuc_btn_ks.webp' : 'assets/images/full_month_misuc_btn_tz.webp',
          width: 54.w,
          height: 54.w,
        ),
        onTap: (){
          logic.startMusicPlay();
        },
      )),
    );
  }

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
              logic.startMusicPlay();
            },
          )
      ),
    ));
  }
}
