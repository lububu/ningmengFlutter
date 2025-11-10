import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/view/tacit/performance/performance_view_view.dart';
import 'package:mika/view/tacit/question/question_view.dart';
import 'package:mika/view/tacit/speak/speak_view.dart';
import 'package:mika/view/tacit/widget/drink_circular_progress_bar.dart';
import 'package:mika/view/widgets/head_with_vip.dart';

import '../../core/widget/appbar/my_appbar.dart';
import '../../core/widget/swing_wrapper/SwingWrapper.dart';
import '../../main.dart';
import 'draw/draw_view.dart';
import 'tacit_logic.dart';
import 'tacit_state.dart';

/// 默契
class TacitPage extends StatelessWidget {
  TacitPage({Key? key}) : super(key: key);

  final TacitLogic logic = Get.put(TacitLogic());
  final TacitState state = Get.find<TacitLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/gird_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
            top: 56.h,
            right: 115.w,
            child: Image.asset('assets/images/tacit_tx_img.png'),
          ),
          Container(
            width: double.infinity,
            height: 44.h + 50.h,
            color: ColorUtil.color_30F2ECE2,
          ),
          Column(
            children: [
              MyAppBar(
                context,
                false,
                title: '默契',
                rightType: 2,
                paddingTop: MediaQuery.of(context).padding.top,
              ),
              Expanded(
                child: ExtendedNestedScrollView(
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) {
                    return <Widget>[
                      SliverToBoxAdapter(
                        child: _buildTotWidget(),
                      ),
                    ];
                  },
                  pinnedHeaderSliverHeightBuilder: () {
                    return 0;
                  },
                  onlyOneScrollInBody: true,
                  body: Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.transparent,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTableWidget(),
                        _buildPage(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 闺蜜答题情况
  Widget _buildOtherAnsweringSituation() {
    return Row(
      children: [
        HeadWithVip(
          head: logic.userCenter.user?.other_user?.head ?? '',
          errHead: logic.userCenter.user?.otherDefaultHead(),
          headSize: 60.w,
          isVip: globalStoreData.mProperty.value?.isOtherVip() == true,
        ),
        SizedBox(
          width: 20.w,
        ),
        SizedBox(
          width: 66.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Obx(() => Text(
                        '${state.otherTotal.value}',
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 6.h, left: 2.w),
                    child: Text(
                      '题',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7C565B,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 4.h,
              ),
              Text(
                '已回答',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorUtil.color_999999,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 8.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60.w,
              constraints: BoxConstraints(
                minWidth: 34.w,
              ),
              alignment: Alignment.center,
              child: Row(
                children: [
                  Obx(() => Text(
                        '${state.otherTotal.value == 0 ? '--' : state.otherRightRate.value}',
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                        ),
                      )),
                  Obx(() => Visibility(
                        visible: state.otherRightRate.value != 0,
                        child: Container(
                          margin: EdgeInsets.only(top: 6.h, left: 2.w),
                          child: Text(
                            '%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_7C565B,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            SizedBox(
              height: 4.h,
            ),
            Text(
              '正确率',
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_999999,
              ),
            ),
          ],
        )
      ],
    );
  }

  /// 自己答题情况
  Widget _buildMyAnsweringSituation() {
    return Row(
      children: [
        HeadWithVip(
          head: logic.userCenter.user?.head ?? '',
          errHead: logic.userCenter.user?.defaultHead(),
          headSize: 60.w,
          isVip: globalStoreData.mProperty.value?.isVip() == true,
        ),
        SizedBox(
          width: 20.w,
        ),
        SizedBox(
          width: 66.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Obx(() => Text(
                        '${state.myTotal.value}',
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 6.h, left: 2.w),
                    child: Text(
                      '题',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7C565B,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 4.h,
              ),
              Text(
                '已回答',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorUtil.color_999999,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 8.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60.w,
              constraints: BoxConstraints(
                minWidth: 34.w,
              ),
              child: Row(
                children: [
                  Obx(() => Text(
                        '${state.myTotal.value == 0 ? '--' : state.myRightRate.value}',
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                        ),
                      )),
                  Obx(() => Visibility(
                        visible: state.myRightRate.value != 0,
                        child: Container(
                          margin: EdgeInsets.only(top: 6.h, left: 2.w),
                          child: Text(
                            '%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_7C565B,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            SizedBox(
              height: 4.h,
            ),
            Text(
              '正确率',
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_999999,
              ),
            ),
          ],
        )
      ],
    );
  }

  /// 默契值
  Widget tacitProgressWidget() {
    return SizedBox(
      width: 124.w,
      height: 124.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/tacit_prss_img.png',
            width: 124.w,
            height: 124.w,
          ),
          Obx(() => CircularProgressBar(
                progress: (state.tacitValue.value).toDouble(),
                strokeWidth: 11.w,
                progressColor: ColorUtil.color_FEDC9A,
              )),
          Container(
            width: 100.w,
            height: 100.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(93.w),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Obx(() => Text(
                      (state.myTotal.value > 0 || state.otherTotal.value > 0)
                          ? '${state.tacitValue.value}'
                          : '${state.tacitValue.value == 0 ? '--' : state.tacitValue.value}',
                      style: TextStyle(
                        fontSize: 30.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700,
                      ),
                    )),
                Text(
                  '默契值',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_999999,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 悬挂布局
  Widget hangWidget() {
    return Container(
      margin: EdgeInsets.only(top: 140.h),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(child: SizedBox(width: 375.w, height: 196.h)),
          Positioned(
            top: 0,
            child: Container(
              alignment: Alignment.center,
              width: 401.w,
              height: 76.h,
              child: Image.asset(
                'assets/images/drip_home_rope_img_new.webp',
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
              left: 8.w,
              child: Obx(() => itemMenuPerformanceWidget(
                      'assets/images/tacit_nywc_img.png',
                      state.performDayStatus.value, () {
                    logic.onClickPerformMenu();
                  }))),
          Positioned(
              left: 100.w,
              top: 42.h,
              child: Obx(() => itemMenuDrawWidget(
                      'assets/images/tacit_nhwc_img.png',
                      state.pictureDayStatus.value, () {
                    logic.onClickPictureMenu();
                  }))),
          Positioned(
            left: 192.w,
            top: 28.h,
            child: Obx(() => itemMenuSpeakWidget(
                    'assets/images/tacit_nswc_img.png',
                    state.speakDayStatus.value, () {
                  logic.onClickSpeakMenu();
                })),
          ),
          Positioned(
            right: 8.w,
            top: 40.h,
            child: Obx(() => itemMenuQuestionWidget(
                    'assets/images/tacit_nwwc_img.png',
                    state.questionDayStatus.value, () {
                  logic.onClickQuestionMenu();
                })),
          ),
        ],
      ),
    );
  }

  /// 上面飘着的选项（你演我猜）
  Widget itemMenuPerformanceWidget(String img, int status, Function onTap) {
    return SwingWrapper(
      onTap: onTap,
      child: Transform.rotate(
        angle: 0.0,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(child: SizedBox(width: 84.w, height: 140.h)),
            Positioned(
              top: 12.h,
              left: 2.w,
              child: GestureDetector(
                child: Stack(
                  children: [
                    Container(
                      width: 84.w,
                      height: 130.h,
                      alignment: Alignment.bottomCenter,
                      padding: EdgeInsets.only(bottom: 12.h),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(img),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: buildMenuButton("performance", status),
                    ),
                    Visibility(
                      visible: status == 1 || status == 2
                          ? globalStoreData.newPerformUnreadNum.value != 0
                              ? true
                              : false
                          : false,
                      child: Container(
                        width: 20.w,
                        height: 20.h,
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(bottom: 2.h),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/tacit_menu_red_bg.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Text(
                          '${globalStoreData.newPerformUnreadNum > 99 ? '99+' : globalStoreData.newPerformUnreadNum}',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            //夹子
            Positioned(
              top: 0.h,
              left: 78.w * 0.5,
              child: Transform.rotate(
                // 保持夹子不倾斜
                angle: 0.0,
                child: Image.asset('assets/images/dariy_add_clip_img.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 上面飘着的选项（你画我猜）
  Widget itemMenuDrawWidget(String img, int status, Function onTap) {
    return SwingWrapper(
      onTap: onTap,
      child: Transform.rotate(
        angle: 0.0,
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Positioned(child: SizedBox(width: 84.w, height: 140.h)),
            Positioned(
              top: 12.h,
              left: 2.w,
              child: Container(
                width: 84.w,
                height: 130.h,
                alignment: Alignment.bottomCenter,
                padding: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(img),
                    fit: BoxFit.fill,
                  ),
                ),
                child: buildMenuButton("draw", status),
              ),
            ),
            //夹子
            Positioned(
              top: 0.h,
              left: 78.w * 0.5,
              child: Transform.rotate(
                // 保持夹子不倾斜
                angle: 0,
                child: Image.asset('assets/images/dariy_add_clip_img.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 上面飘着的选项（你说我猜）
  Widget itemMenuSpeakWidget(String img, int status, Function onTap) {
    return SwingWrapper(
      onTap: onTap,
      child: Transform.rotate(
        angle: 0.0, // 角度
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Positioned(child: SizedBox(width: 94.w, height: 140.h)),
            Positioned(
              top: 12.h,
              left: 2.w,
              child: Stack(
                children: [
                  Container(
                    width: 84.w,
                    height: 130.h,
                    alignment: Alignment.bottomCenter,
                    padding: EdgeInsets.only(bottom: 12.h),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(img),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: buildMenuButton("speak", status),
                  ),
                  Visibility(
                    visible: status == 1 || status == 2
                        ? globalStoreData.sayAndGuessUnreadNum.value != 0
                            ? true
                            : false
                        : false,
                    child: Container(
                      width: 20.w,
                      height: 20.h,
                      alignment: Alignment.center,
                      padding: EdgeInsets.only(bottom: 2.h),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                              AssetImage('assets/images/tacit_menu_red_bg.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '${globalStoreData.sayAndGuessUnreadNum > 99 ? '99+' : globalStoreData.sayAndGuessUnreadNum}',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            //夹子
            Positioned(
              top: 0.h,
              left: 78.w * 0.5,
              child: Transform.rotate(
                // 保持夹子不倾斜
                angle: -0.2,
                child: Image.asset('assets/images/dariy_add_clip_img.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 上面飘着的选项（你问我猜）
  Widget itemMenuQuestionWidget(String img, int status, Function onTap) {
    return SwingWrapper(
      onTap: onTap,
      child: Transform.rotate(
        angle: 0.0, // 角度
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Positioned(child: SizedBox(width: 84.w, height: 140.h)),
            Positioned(
              top: 12.h,
              left: 2.w,
              child: Container(
                width: 84.w,
                height: 130.h,
                alignment: Alignment.bottomCenter,
                padding: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(img),
                    fit: BoxFit.fill,
                  ),
                ),
                child: buildMenuButton("question", status),
              ),
            ),
            //夹子
            Positioned(
              top: 0.h,
              left: 78.w * 0.5,
              child: Transform.rotate(
                // 保持夹子不倾斜
                angle: -0.2,
                child: Image.asset('assets/images/dariy_add_clip_img.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 选项按钮
  Widget buildMenuButton(String type, int status) {
    Widget btnWidget = Container();
    switch (type) {
      case "performance":
        // 你演我猜
        switch (status) {
          case 1:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去答题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_white.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去表演',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_93ACD6),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_red.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去出题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
        }
        break;
      case "draw":
        // 你画我猜
        switch (status) {
          case 1:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去答题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_white.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '催一催',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_93ACD6),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_red.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去出题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
        }
        break;
      case "speak":
        // 你说我猜
        switch (status) {
          case 1:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去答题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_white.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去表演',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_93ACD6),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_red.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去出题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
        }
        break;
      case "question":
        // 你问我猜
        switch (status) {
          case 1:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去答题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_white.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '催一催',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_93ACD6),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 72.w,
              height: 28.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_red.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去出题',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
        }
        break;
    }
    return btnWidget;
  }

  Widget _buildTotWidget() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/tacit_fg_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 8.h, right: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    _buildOtherAnsweringSituation(),
                    SizedBox(
                      height: 10.h,
                    ),
                    _buildMyAnsweringSituation(),
                  ],
                ),
                tacitProgressWidget()
              ],
            ),
          ),
          hangWidget()
        ],
      ),
    );
  }

  Widget _buildTableWidget() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(left: 6.w, right: 6.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      color: Colors.transparent,
                      padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Visibility(
                                visible: state.pageCount.value == 0,
                                child: Image.asset(
                                  'assets/images/tacit_line_img.png',
                                  width: 68.w,
                                  height: 12.h,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Text(
                                '你演我猜',
                                style: TextStyle(
                                    fontSize: state.pageCount.value == 0
                                        ? 18.sp
                                        : 14.sp,
                                    color: state.pageCount.value == 0
                                        ? ColorUtil.color_7C565B
                                        : ColorUtil.color_507C565B,
                                    fontWeight: state.pageCount.value == 0
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                    fontFamily: state.pageCount.value == 0
                                        ? "jnbbhFont"
                                        : ""),
                              )
                            ],
                          ),
                          Obx(() => Visibility(
                                visible: state.performDayStatus.value == 1
                                    ? true
                                    : false,
                                child: Container(
                                  width: 10.w,
                                  height: 10.h,
                                  margin: EdgeInsets.only(left: 2.w, top: 4.h),
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                          'assets/images/tacit_menu_red_img.png'),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ))
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(0);
                    },
                  )),
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      color: Colors.transparent,
                      padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Visibility(
                                visible: state.pageCount.value == 1,
                                child: Image.asset(
                                  'assets/images/tacit_line_img.png',
                                  width: 68.w,
                                  height: 12.h,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Text(
                                '你画我猜',
                                style: TextStyle(
                                    fontSize: state.pageCount.value == 1
                                        ? 18.sp
                                        : 14.sp,
                                    color: state.pageCount.value == 1
                                        ? ColorUtil.color_7C565B
                                        : ColorUtil.color_507C565B,
                                    fontWeight: state.pageCount.value == 1
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                    fontFamily: state.pageCount.value == 1
                                        ? "jnbbhFont"
                                        : ""),
                              )
                            ],
                          ),
                          Visibility(
                            visible: state.pictureDayStatus.value == 1
                                ? true
                                : false,
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              margin: EdgeInsets.only(left: 2.w, top: 4.h),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/tacit_menu_red_img.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(1);
                    },
                  )),
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      color: Colors.transparent,
                      padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Visibility(
                                visible: state.pageCount.value == 2,
                                child: Image.asset(
                                  'assets/images/tacit_line_img.png',
                                  width: 68.w,
                                  height: 12.h,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Text(
                                '你说我猜',
                                style: TextStyle(
                                    fontSize: state.pageCount.value == 2
                                        ? 18.sp
                                        : 14.sp,
                                    color: state.pageCount.value == 2
                                        ? ColorUtil.color_7C565B
                                        : ColorUtil.color_507C565B,
                                    fontWeight: state.pageCount.value == 2
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                    fontFamily: state.pageCount.value == 2
                                        ? "jnbbhFont"
                                        : ""),
                              )
                            ],
                          ),
                          Visibility(
                            visible:
                                state.speakDayStatus.value == 1 ? true : false,
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              margin: EdgeInsets.only(left: 2.w, top: 4.h),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/tacit_menu_red_img.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(2);
                    },
                  )),
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      color: Colors.transparent,
                      padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Visibility(
                                visible: state.pageCount.value == 3,
                                child: Image.asset(
                                  'assets/images/tacit_line_img.png',
                                  width: 68.w,
                                  height: 12.h,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Text(
                                '你问我猜',
                                style: TextStyle(
                                    fontSize: state.pageCount.value == 3
                                        ? 18.sp
                                        : 14.sp,
                                    color: state.pageCount.value == 3
                                        ? ColorUtil.color_7C565B
                                        : ColorUtil.color_507C565B,
                                    fontWeight: state.pageCount.value == 3
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                    fontFamily: state.pageCount.value == 3
                                        ? "jnbbhFont"
                                        : ""),
                              )
                            ],
                          ),
                          Visibility(
                            visible: state.questionDayStatus.value == 1
                                ? true
                                : false,
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              margin: EdgeInsets.only(left: 2.w, top: 4.h),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/tacit_menu_red_img.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(3);
                    },
                  ))
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPage() {
    return Expanded(
      child: PageView.builder(
        controller: state.pageController,
        onPageChanged: (index) {
          logic.onCheckTabToPage(index);
        },
        itemCount: 4,
        physics: const PageScrollPhysics(parent: BouncingScrollPhysics()),
        itemBuilder: (BuildContext context, int index) {
          return returnLayout(index, context);
        },
      ),
    );
  }

  /// 返回对应的ViewPager布局
  Widget returnLayout(int index, BuildContext context) {
    if (index == 0) {
      return PerformanceViewPage();
    } else if (index == 1) {
      return DrawPage();
    } else if (index == 2) {
      return SpeakPage();
    } else if (index == 3) {
      return QuestionPage();
    } else {
      return Container();
    }
  }
}
