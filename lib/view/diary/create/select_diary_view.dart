import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/diary/create/select_diary_logic.dart';
import 'package:mika/view/diary/create/select_diary_state.dart';
import 'package:mika/view/diary/create/animated_Image_widget.dart';

import '../../../app.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../event/home_refresh_event.dart';

class SelectDiaryPage extends StatelessWidget {
  SelectDiaryPage({Key? key}) : super(key: key);

  final SelectDiaryLogic logic = Get.put(SelectDiaryLogic());
  final SelectDiaryState state = Get.find<SelectDiaryLogic>().state;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/gird_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  state.moodIndex.value == ""
                      ? MyAppBar(
                    context,
                    false,
                    title: '',
                    rightType: 2,
                    paddingTop: MediaQuery.of(context).padding.top,
                    onLeftClick: () {
                      if (state.source.value == "remind") {
                        App.eventBus.fire(GreetCloseEvent());
                      }
                      Get.back();
                    },
                  )
                      : Container(
                    padding: EdgeInsets.only(
                        top: MediaQuery.of(context).padding.top),
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: 12.h,
                        bottom: 0,
                        child: Container(
                          width: 300.w,
                          height: 18.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.h),
                            color: const Color(0xffFFF2DD),
                          ),
                        ),
                      ),
                      Positioned(
                        child: Container(
                          width: 300.w,
                          height: 20.h,
                          child: Text(
                            state.moodIndex.value == ""
                                ? 'Hi 从夹子上把今日的心情取下来吧～'
                                : '',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: ColorUtil.color_7C565B,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      Positioned(
                        left: 40.w,
                        top: 38.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_calm.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(1);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 149.w,
                        top: 73.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_happyyk.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(2);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 271.w,
                        top: 88.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_tired.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(3);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 297.w,
                        top: 209.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_happiness.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(4);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 213.w,
                        top: 239.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_sad.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(5);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 118.w,
                        top: 268.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_irritable.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(6);
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        left: 6.w,
                        top: 287.h,
                        child: SizedBox(
                          width: 70.w,
                          height: 70.h,
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/dariy_mood_happykx.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              logic.onMoodClick(7);
                            },
                          ),
                        ),
                      ),

                      // 上层的视图，不拦截触摸事件
                      Positioned(
                        child: IgnorePointer(
                          // 将 IgnorePointer 移到 Positioned 的子级
                          ignoring: true,
                          child: SizedBox(
                            width: 375.w,
                            height: 536.h,
                            child: Image.asset(
                              'assets/images/dariy_select_bg.png',
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Obx(
                  () => state.showAnimation.value
                  ? Container(
                color: Colors.transparent,
                child: AnimatedDiaryImageWidget(
                  backgroundImage: state.stateTypeBgImg,
                  foregroundImage: state.stateTypeImg,
                  startWidth: 70.w,
                  startHeight: 70.h,
                  endWidth: 160.w,
                  endHeight: 160.h,
                  startTop: state.stateStartTop,
                  startLeft: state.stateStartLeft,
                  endTop: 376.h - state.statusBarHeight.value - 20.h,
                  endLeft: 107.w,
                  text: state.stateDescStr,
                  duration: Duration(
                      milliseconds:
                      state.moodIndex.value == "" ? 600 : 480),
                  onAnimationEnd: () {
                    logic.onAnimationEnd();
                  },
                ),
              )
                  : SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}