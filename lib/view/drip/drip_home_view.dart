import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/dialog/home_infomation_bottom.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/drip/drip_home_logic.dart';
import 'package:mika/view/drip/drip_home_state.dart';
import 'package:mika/view/drip/widget/adaptive_ring_page.dart';
import 'package:mika/view/drip/widget/scale_animatedicon.dart';

import '../../core/widget/swing_wrapper/SwingWrapper.dart';

///点滴 首页
class DripHomePage extends StatefulWidget {
  @override
  _DripHomePageState createState() => _DripHomePageState();
}

class _DripHomePageState extends State<DripHomePage> {
  final DripHomeLogic logic = DripHomeLogic();
  final DripHomeState state = DripHomeState();
  UserManager userCenter = Get.find<UserManager>();

  @override
  void initState() {
    super.initState();
    logic.state = state;
    state.reset();
    logic.init();
  }

  @override
  void dispose() {
    logic.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => Container(
            decoration: const BoxDecoration(
              color: ColorUtil.color_F9F7F5,
              image: DecorationImage(
                image: AssetImage('assets/images/gird_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.bottomCenter,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/drip_home_bg_img.png',
                  fit: BoxFit.fill,
                ),
                Column(
                  children: [
                    SizedBox(
                      height: 44 + state.statusBarHeight.value,
                    ),
                    TopWidget(),
                    Expanded(
                        child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(top: 44.h),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/drip_home_diary_bg.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 28, left: 28),
                                    child: Row(
                                      children: [
                                        Text(
                                          state.toDay.value,
                                          style: TextStyle(
                                              fontSize: 26.sp,
                                              color: ColorUtil.color_846065,
                                              fontWeight: FontWeight.w700),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(
                                              top: 8, left: 8),
                                          child: Text(
                                            state.toYearMonth.value,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              color: ColorUtil.color_846065,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 48, left: 28),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '心情日记',
                                          style: TextStyle(
                                              fontSize: 20.sp,
                                              color: ColorUtil.color_7C565B,
                                              fontWeight: FontWeight.w700),
                                        ),
                                        Container(
                                          width: 80.w,
                                          height: 1.h,
                                          color: ColorUtil.color_7C565B,
                                          margin: const EdgeInsets.only(
                                              top: 12, bottom: 12),
                                        ),
                                        Row(
                                          children: [
                                            Obx(() => Text(
                                                  state.writeDiaryStr.value,
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    color:
                                                        ColorUtil.color_908585,
                                                  ),
                                                )),
                                            SizedBox(
                                              width: 8.w,
                                            ),
                                            Image.asset(
                                              'assets/images/drip_diary_right_img.png',
                                              fit: BoxFit.fill,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              buildDiaryWidget()
                            ],
                          ),
                        ),
                        GestureDetector(
                          child: Container(
                            width: double.infinity,
                            height: 210.h,
                            margin: EdgeInsets.only(top: 44.h),
                            color: Colors.transparent,
                          ),
                          onTap: () {
                            ssReportSSEEvent("record_ck",
                                parameters: {"entrance": "心情日记"});
                            Get.toNamed(Routes.calendarPage);
                          },
                        ),
                        Obx(() => Visibility(
                              visible: state.writeDiaryType.value == 2 ||
                                  state.writeDiaryType.value == 3,
                              child: Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: GestureDetector(
                                  child: Container(
                                    height: 110.h,
                                    color: Colors.transparent,
                                  ),
                                  onTap: () {
                                    ssReportSSEEvent("record_ck",
                                        parameters: {"entrance": "心情日记"});
                                    Get.toNamed(Routes.calendarPage);
                                  },
                                ),
                              ),
                            )),
                        fixedRotateButton()
                      ],
                    )),
                  ],
                ),
                updateAndRemindButton(),
                Obx(() => Positioned(
                  top: state.statusBarHeight.value,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/drip_mika_logo.webp',
                    width: 123.w,
                    height: 60.h,
                  ),
                )),
                MyAppBar(
                  context,
                  false,
                  title: '',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                  bgColor: Colors.transparent,
                  onLeftClick: () {
                    logic.closePage();
                  },
                ),
              ],
            )),
      ),
    );
  }

  /// 顶部布局
  Widget TopWidget() {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(child: SizedBox(width: 375.w, height: 208.h)),
          Positioned(
            top: 0,
            child: Container(
              alignment: Alignment.center,
              width: 401.w,
              height: 76.h,
              child: Image.asset(
                'assets/images/drip_home_rope_img1.png',
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
              left: 50.w,
              top: 52.h,
              child: itemMenuWidget(
                  'assets/images/drip_home_item_photo_img1.png',
                  isLeft: true, () {
                ssReportSSEEvent("record_ck",
                    parameters: {"entrance": "mika相册"});
                if (state.isClick == true) {
                  return;
                }
                state.isClick = true;
                //加入一个延迟
                Future.delayed(const Duration(milliseconds: 1000), () {
                  state.isClick = false;
                  Get.toNamed(Routes.dripMain);
                  // logic.userCenter.loadRedPointData();
                });
              })),
          Positioned(
            right: 50.w,
            top: 56.h,
            child: itemMenuWidget(
                'assets/images/drip_home_item_commemorate_img1.png',
                isLeft: false, () {
              ssReportSSEEvent("record_ck", parameters: {"entrance": "纪念日"});
              if (state.isClick == true) {
                return;
              }
              state.isClick = true;
              //加入一个延迟
              Future.delayed(const Duration(milliseconds: 1000), () {
                state.isClick = false;
                Get.toNamed(Routes.commemorate);
              });
            }),
          ),
        ],
      ),
    );
  }

  ///上面飘着的选项
  Widget itemMenuWidget(String img, Function onTap, {bool isLeft = false}) {
    return SwingWrapper(
      onTap: onTap,
      child: Transform.rotate(
        angle: isLeft ? 0.1 : -0.1, // 左边菜单向右倾斜，右边菜单向左倾斜
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Container(
              margin: EdgeInsets.only(top: 10.h),
              child: Image.asset(
                img,
                fit: BoxFit.fill,
                width: 116.w,
                height: 134.h,
              ),
            ),
            //夹子
            Positioned(
              top: 0.h,
              left: 110.w * 0.5,
              child: Transform.rotate(
                // 保持夹子不倾斜
                angle: isLeft ? 0.05 : -0.05,
                child: Image.asset('assets/images/dariy_add_clip_img.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 显示对应心情日记布局
  Widget buildDiaryWidget() {
    return state.writeDiaryType.value == 0 || state.writeDiaryType.value == 1
        ? buildAnimatedDiaryDefaultWidget()
        : state.writeDiaryType.value == 2 || state.writeDiaryType.value == 3
            ? diaryExistWidget()
            : Container();
  }

  /// 双方都没有日记或只有对方有日记
  Widget buildAnimatedDiaryDefaultWidget() {
    return Container(
      width: 375.w,
      height: 267.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/drip_diary_yh.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          // 烦躁
          Positioned(
            bottom: 26.h,
            left: 30.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      6, 'assets/images/home_riji_img1.png', '烦躁'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('6');
                  },
                )),
          ),

          // 难过
          Positioned(
            bottom: 98.h,
            left: 42.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      5, 'assets/images/home_riji_img2.png', '难过'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('5');
                  },
                )),
          ),

          // 平静
          Positioned(
            bottom: 156.h,
            left: 78.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      4, 'assets/images/home_riji_img3.png', '平静'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('1');
                  },
                )),
          ),

          // 开心
          Positioned(
            bottom: 186.h,
            left: 135.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      3, 'assets/images/home_riji_img4.png', '开心'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('7');
                  },
                )),
          ),

          // 幸福
          Positioned(
            bottom: 186.h,
            right: 135.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      2, 'assets/images/home_riji_img5.png', '幸福'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('4');
                  },
                )),
          ),

          // 疲倦
          Positioned(
            bottom: 156.h,
            right: 78.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      1, 'assets/images/home_riji_img6.png', '疲倦'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('3');
                  },
                )),
          ),

          // 兴奋
          Positioned(
            bottom: 98.h,
            right: 42.w,
            child: Obx(() => GestureDetector(
                  child: animatedEmojiWidget(
                      0, 'assets/images/home_riji_img7.png', '兴奋'),
                  onTap: () {
                    ssReportSSEEvent("record_ck",
                        parameters: {"entrance": "心情日记"});
                    logic.toCreateDiary('2');
                  },
                )),
          ),

          Positioned(
            left: 94.w,
            right: 94.w,
            top: 100.h,
            child: GestureDetector(
              child: Container(
                height: 160.h,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(120.w),
                      topLeft: Radius.circular(120.w),
                      bottomRight: Radius.circular(100.w),
                      bottomLeft: Radius.circular(100.w)),
                ),
              ),
              onTap: () {
                Get.toNamed(Routes.calendarPage);
              },
            ),
          )
        ],
      ),
    );
  }

  /// 单个动画表情控件
  Widget animatedEmojiWidget(int index, String assetPath, String label) {
    final emoji = logic.state.emojiAnimations[index];
    return AnimatedOpacity(
      opacity: emoji.opacity.value,
      duration: const Duration(milliseconds: 500),
      child: AnimatedScale(
        scale: emoji.scale.value,
        duration: const Duration(milliseconds: 700),
        curve: Curves.elasticOut,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(assetPath),
            SizedBox(height: 10.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: ColorUtil.color_908585,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 双方都有日记或只有自己有日记
  Widget diaryExistWidget() {
    return Container(
      width: 375.w,
      height: 267.h,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 135.h,
            color: Colors.transparent,
            margin: const EdgeInsets.only(left: 20, right: 20, top: 22),
            child: Column(
              children: [
                Obx(() => GridView.builder(
                      shrinkWrap: true,
                      itemCount: state.otherSideItems.value.length,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 6,
                        childAspectRatio: 0.94,
                      ),
                      itemBuilder: (context, index) {
                        return Obx(() => GestureDetector(
                              child: Image.asset(
                                  '${state.otherSideItems.value[index].imgUrl}',
                                  width: 38.w,
                                  height: 38.h),
                              onTap: () {
                                ssReportSSEEvent("record_ck",
                                    parameters: {"entrance": "心情日记"});
                                if (state.otherSideItems.value[index].imgUrl !=
                                    'assets/images/home_riji_bg2.png') {
                                  Get.toNamed(Routes.detailsDiary,
                                      arguments: {
                                        "diaryDate":
                                            "${state.otherSideItems[index].time}"
                                      });
                                }
                              },
                            ));
                      },
                    )),
                SizedBox(
                  height: 4.h,
                ),
                Obx(() => GridView.builder(
                      shrinkWrap: true,
                      itemCount: state.mySideItems.length,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 6,
                        childAspectRatio: 0.94,
                      ),
                      itemBuilder: (context, index) {
                        return Obx(() => GestureDetector(
                              child: Image.asset(
                                  '${state.mySideItems.value[index].imgUrl}',
                                  width: 38.w,
                                  height: 38.h),
                              onTap: () {
                                ssReportSSEEvent("record_ck",
                                    parameters: {"entrance": "心情日记"});

                                // 获取点击的日期字符串
                                String clickedDateStr = state.mySideItems[index].time!;
                                // 将点击日期字符串转换为DateTime对象
                                DateTime clickedDate = DateTime.parse(clickedDateStr);
                                // 获取当前日期（去掉时间部分）
                                DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
                                // 判断是否为今天
                                bool isToday = clickedDate.isAtSameMomentAs(today);

                                if(state.mySideItems.value[index].imgUrl != 'assets/images/home_riji_bg1.png'){
                                  Get.toNamed(Routes.detailsDiary, arguments: {"diaryDate": "${state.mySideItems[index].time}"});
                                }else{
                                  if (clickedDate.isAfter(today)) {
                                    MyToastUtil.showFormalToast('不可记录未来的日记呦');
                                  }else{
                                    if (isToday) {
                                      // 如果是今天
                                      Get.toNamed(Routes.selectDiary);
                                    } else {
                                      // 不是今天
                                      Get.toNamed(Routes.selectDiary, arguments: {'date': clickedDateStr});
                                    }
                                  }
                                }
                              },
                            ));
                      },
                    )),
                SizedBox(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: state.weekItems,
                )
              ],
            ),
          )
          /*GestureDetector(
            onTap: () {
              ssReportSSEEvent("record_ck", parameters: {"entrance": "心情日记"});
              Get.toNamed(Routes.detailsDiary);
            },
            child: Container(
              width: double.infinity,
              height: 135.h,
              color: Colors.transparent,
              margin: const EdgeInsets.only(left: 20, right: 20, top: 22),
              child: Column(
                children: [
                  Obx(() => GridView.builder(
                        shrinkWrap: true,
                        itemCount: state.otherSideItems.value.length,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 6,
                          childAspectRatio: 0.94,
                        ),
                        itemBuilder: (context, index) {
                          return Obx(() => Image.asset(
                              '${state.otherSideItems.value[index].imgUrl}',
                              width: 38.w,
                              height: 38.h));
                        },
                      )),
                  SizedBox(
                    height: 4.h,
                  ),
                  Obx(() => GridView.builder(
                        shrinkWrap: true,
                        itemCount: state.mySideItems.length,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 6,
                          childAspectRatio: 0.94,
                        ),
                        itemBuilder: (context, index) {
                          return Image.asset(
                              '${state.mySideItems.value[index].imgUrl}',
                              width: 38.w,
                              height: 38.h);
                        },
                      )),
                  SizedBox(
                    height: 8.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: state.weekItems,
                  )
                ],
              ),
            ),
          ),*/
        ],
      ),
    );
  }

  /// 更新和催一催按钮
  Widget updateAndRemindButton() {
    return Positioned(
      top: 320.h,
      right: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 122.w,
            height: 58.h,
            margin: EdgeInsets.only(right: 68.w),
            child: Obx(() => Container(
                child: state.writeDiaryType.value == 1 ||
                        state.writeDiaryType.value == 3
                    ? GestureDetector(
                        child: Image.asset(
                          'assets/images/drip_diary_update.png',
                          fit: BoxFit.fill,
                        ),
                        onTap: () {
                          ssReportSSEEvent("record_ck",
                              parameters: {"entrance": "心情日记"});
                          // 获取当天时间
                          final toDay = "${Jiffy.now().format(pattern: 'yyyy-MM-dd')} 00:00:00";
                          Get.toNamed(Routes.detailsDiary, arguments: {
                            "diaryDate": toDay
                          })?.then((value) {
                            logic.loadDiaryMoods();
                          });
                        },
                      )
                    : state.writeDiaryType.value == 2
                        ? GestureDetector(
                            child: Image.asset(
                              'assets/images/drip_diary_urge.png',
                              fit: BoxFit.fill,
                            ),
                            onTap: () {
                              ssReportSSEEvent("record_ck",
                                  parameters: {"entrance": "心情日记"});
                              logic.sendMessage('我已书就日记，盼你续写～');
                            },
                          )
                        : Container())),
          ),
          GestureDetector(
            child: Container(
              child: Image.asset(
                'assets/images/drip_diary_img.png',
                width: 174.w,
                height: 102.h,
                fit: BoxFit.fill,
              ),
            ),
            onTap: () {
              ssReportSSEEvent("record_ck",
                  parameters: {"entrance": "心情日记"});
              Get.toNamed(Routes.calendarPage);
            },
          )
        ],
      ),
    );
  }

  /// 固定旋转按钮
  Widget fixedRotateButton() {
    return Positioned(
      bottom: 26.h,
      left: 0,
      right: 20.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              const SizedBox(
                height: 38,
              ),
              SizedBox(
                height: 10.h,
              ),
              Text(
                '',
                style:
                    TextStyle(fontSize: 10.sp, color: ColorUtil.color_908585),
              ),
            ],
          ),
          GestureDetector(
            child: Container(
                width: 54.w,
                height: 54.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/drip_diary_btn.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Obx(() => AnimatedRotation(
                      duration: const Duration(milliseconds: 1500),
                      curve: Curves.elasticOut,
                      turns: state.buttonRotationAngle *
                          (0.15915), // 弧度转圈数（1圈=6.2832弧度）
                      child:
                          Image.asset('assets/images/drip_diary_btn_img.png'),
                    ))),
            onTap: () {
              logic.closePage();
            },
          ),
        ],
      ),
    );
  }
}
