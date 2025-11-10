import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../user/user_center.dart';
import 'already_week_book_logic.dart';
import 'already_week_book_state.dart';

/// 满周游戏-手账
class AlreadyWeekBookPage extends StatelessWidget {
  AlreadyWeekBookPage({Key? key}) : super(key: key);

  final AlreadyWeekBookLogic logic = Get.put(AlreadyWeekBookLogic());
  final AlreadyWeekBookState state = Get.find<AlreadyWeekBookLogic>().state;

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
              image: AssetImage('assets/images/full_week_accout_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              _buildPenImageLayout(),
              Positioned(
                right: 12,
                bottom: 30.h,
                child:
                    Obx(() => _buildPageTurningButton(state.currentPage.value)),
              ),
              Column(
                children: [
                  _buildAppBar(),
                  Stack(
                    children: [
                      Obx(() => _buildPage(state.currentPage.value)),
                      _buildPageTurningAnimation(),
                    ],
                  ),
                ],
              ),
              _buildCloseBookAnimation()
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
              logic.skip();
            },
          )
        ],
      ),
    );
  }

  /// 构建翻页按钮
  Widget _buildPageTurningButton(int index) {
    Widget btn = Container();
    switch (index) {
      case 0:
        btn = _buildFirstPageTurningButton();
        break;
      case 1:
        btn = _buildSecondPageTurningButton();
        break;
      case 2:
        btn = _buildThirdPageTurningButton();
        break;
      case 3:
        btn = _buildFourthPageTurningButton();
        break;
      case 4:
        btn = _buildFifthPageTurningButton();
        break;
    }
    return btn;
  }

  /// 构建翻页内容
  Widget _buildPage(int index) {
    Widget page = Container();
    switch (index) {
      case 0:
        page = _buildFirstPage();
        break;
      case 1:
        page = _buildSecondPage();
        break;
      case 2:
        page = _buildThirdPage();
        break;
      case 3:
        page = _buildFourthPage();
        break;
      case 4:
        page = _buildFifthPage();
        break;
    }
    return page;
  }

  /// 第一页
  Widget _buildFirstPage() {
    return Container(
      width: double.infinity,
      height: 605.h,
      margin: EdgeInsets.only(top: 1.h),
      padding: EdgeInsets.only(top: 84.h, left: 20.w, right: 40.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_week_accout_book_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Opacity(
        opacity: state.firstPageOpacity.value,
        child: Column(
          children: [
            Text(
              logic.formatDate(),
              style: TextStyle(
                fontSize: 16.sp,
                color: ColorUtil.color_C4D177,
                fontWeight: FontWeight.w700,
                fontFamily: 'jcytFont',
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 16.h),
              height: 32.h,
              width: 79.w,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/full_week_accout_hr1.webp',
                      width: 77.w,
                      height: 20.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Text(
                    '那一天',
                    style: TextStyle(
                      fontSize: 19.sp,
                      color: ColorUtil.color_815C60,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'jcytFont',
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 18.h),
              height: 34.h,
              width: 185.w,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/full_week_accout_hr2.webp',
                      width: 183.w,
                      height: 20.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Text(
                    '你们走进了我的生命',
                    style: TextStyle(
                      fontSize: 19.sp,
                      color: ColorUtil.color_815C60,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'jcytFont',
                    ),
                  )
                ],
              ),
            ),
            Container(
              width: 297.w,
              height: 290.h,
              margin: EdgeInsets.only(top: 16.h),
              padding: EdgeInsets.only(left: 36.w, right: 18.w, top: 45.h),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image:
                      AssetImage('assets/images/full_week_accout_rili_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 星期标题
                  GridView.builder(
                    shrinkWrap: true,
                    itemCount: 7,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      mainAxisSpacing: 0,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.1,
                    ),
                    itemBuilder: (context, index) {
                      return Text(
                        '周${state.weekDays[index]}',
                        style: TextStyle(
                            color: ColorUtil.color_846065, fontSize: 12.sp),
                      );
                    },
                  ),
                  // 日历
                  _buildDayGrid(logic.getTime("year"), logic.getTime("month"), logic.getDaysInMonth(), logic.getTime("day"))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 构建日期网格
  Widget _buildDayGrid(int year, int month, int daysInMonth, int incubateDay) {
    // 获取当前日期对象（只包含年月日）
    final now = DateTime.now();

    // 计算当月第一天的星期（1 = 周一，7 = 周日）
    final firstDayOfMonth = DateTime(year, month, 1);
    final firstDayWeekday = firstDayOfMonth.weekday;

    // 需要留空的天数（周一为0索引）
    final leadingEmptyDays = (firstDayWeekday - 1) % 7;

    // 总格子数（6行 * 7列）
    const totalCells = 42;

    return Expanded(
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: totalCells,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisSpacing: 10,
          crossAxisSpacing: 1,
          childAspectRatio: 1.5,
        ),
        itemBuilder: (context, gridIndex) {
          // 如果是在当月第一天之前的格子，显示空白
          if (gridIndex < leadingEmptyDays) {
            return Container();
          }

          // 计算当前格子对应的日期（从1开始）
          final dayOfMonth = gridIndex - leadingEmptyDays + 1;

          // 如果超出当月天数，显示空白
          if (dayOfMonth > daysInMonth) {
            return Container();
          }

          // 创建当前日期对象
          final cellDate = DateTime(year, month, dayOfMonth);

          // 检查日期是否是今天
          final isToday = cellDate.day == incubateDay;

          return Container(
            alignment: Alignment.topCenter,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Visibility(
                  visible: isToday,
                  child: Image.asset(
                    'assets/images/full_week_accout_rili_item_bg.webp',
                    width: 30.w,
                    height: 22.h,
                    fit: BoxFit.fill,
                  ),
                ),
                Text(
                  '${cellDate.day}',
                  style:
                      TextStyle(color: ColorUtil.color_815C60, fontSize: 12.sp),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  /// 第二页
  Widget _buildSecondPage() {
    return Container(
      width: double.infinity,
      height: 605.h,
      margin: EdgeInsets.only(top: 1.h),
      padding: EdgeInsets.only(top: 70.h, bottom: 40.h, left: 40.w, right: 50.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_week_accout_book_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Opacity(
        opacity: state.secondPageOpacity.value,
        child: Column(
          children: [
            Image.asset(
              'assets/images/full_week_accout_three_img.webp',
              width: 300.w,
              height: 239.h,
              fit: BoxFit.fill,
            ),
            Container(
              margin: EdgeInsets.only(top: 30.h, left: 30.w, right: 30.w),
              child: Text(
                '${Get.find<UserManager>().rxUser.value?.gender == '男' ? '爸比' : '妈咪'}：\n${logic.formatDate()}你们将我召唤出来，让我拥有了一个家\n在蛋里等待”拯救”、破壳亲眼看世界、一点点跟家具”熟悉”...这七天有太多回忆，\n谢谢你们出现给了我幸福。',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15.sp,
                    color: ColorUtil.color_815C60,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'jcytFont',
                    height: 1.8),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 第三页
  Widget _buildThirdPage() {
    return Container(
      width: double.infinity,
      height: 605.h,
      margin: EdgeInsets.only(top: 1.h),
      padding: EdgeInsets.only(top: 80.h, left: 40.w, right: 40.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_week_accout_book_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Obx(() => Opacity(
            opacity: state.thirdPageOpacity.value,
            child: Column(
              children: [
                Text(
                  '这段时间，我们一起',
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: ColorUtil.color_815C60,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'jcytFont',
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 9.h),
                  height: 30.h,
                  width: 200.w,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Image.asset(
                          'assets/images/full_week_accout_hr2.webp',
                          width: 183.w,
                          height: 20.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Text(
                        '完成了很多有意义的故事',
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: ColorUtil.color_815C60,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'jcytFont',
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 30.h),
                    child: Stack(
                      children: [
                        Obx(() => state.footprintList.length >= 1 ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 149.w,
                              height: 114.h,
                              padding: const EdgeInsets.all(6),
                              color: Colors.white,
                              child: Image.network(
                                '${state.footprintList[0].img}',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ) : SizedBox(
                          width: 149.w,
                          height: 114.h,
                        )),
                        Obx(() => state.footprintList.length >= 2 ? Row(
                          children: [
                            Container(
                              width: 149.w,
                              height: 114.h,
                              color: Colors.white,
                              padding: const EdgeInsets.all(6),
                              margin: EdgeInsets.only(
                                  top: 117.h /
                                      (state.footprintList.length == 5 ? 2 : 1.8),
                                  left: 12.w),
                              child: Image.network(
                                '${state.footprintList[1].img}',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ) : SizedBox(
                          width: 149.w,
                          height: 114.h,
                        )),
                        Obx(() => state.footprintList.length >= 3 ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 149.w,
                              height: 114.h,
                              color: Colors.white,
                              padding: const EdgeInsets.all(6),
                              margin: EdgeInsets.only(
                                  top: (117.h + 117.h) /
                                      (state.footprintList.length == 5 ? 1.8 : 1.6)),
                              child: Image.network(
                                '${state.footprintList[2].img}',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ) : SizedBox(
                          width: 149.w,
                          height: 114.h,
                        )),
                        Obx(() => state.footprintList.length >= 4 ? Row(
                          children: [
                            Container(
                              width: 149.w,
                              height: 114.h,
                              color: Colors.white,
                              padding: const EdgeInsets.all(6),
                              margin: EdgeInsets.only(
                                  top: (117.h + 117.h + 117.h) /
                                      (state.footprintList.length == 5 ? 1.75 : 1.7)),
                              child: Image.network(
                                '${state.footprintList[3].img}',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ) : SizedBox(
                          width: 149.w,
                          height: 114.h,
                        )),
                        Obx(() => state.footprintList.length >= 5 ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 149.w,
                              height: 114.h,
                              color: Colors.white,
                              margin: EdgeInsets.only(
                                  top: (117.h + 117.h + 117.h + 117.h) / 1.65,
                                  right: 18.w),
                              child: Image.network(
                                '${state.footprintList[4].img}',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ) : SizedBox(
                          width: 149.w,
                          height: 114.h,
                        )),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )),
    );
  }

  /// 第四页
  Widget _buildFourthPage() {
    return Container(
      width: double.infinity,
      height: 605.h,
      margin: EdgeInsets.only(top: 1.h),
      padding: EdgeInsets.only(top: 70.h, left: 30.w, right: 30.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_week_accout_book_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Obx(() => Opacity(
            opacity: state.fourthPageOpacity.value,
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 285.w,
                      height: 212.h,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/full_week_accout_four_img1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '你们包容我的跳脱与胡闹\n理解我那些不着边际的抽象\n而我也读得懂你们眼底的温柔\n更听得见每句唠叨背后\n那份为我操碎了的心和始终滚烫热烈的爱',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 15.sp,
                            color: ColorUtil.color_815C60,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'jcytFont',
                            height: 1.8),
                      ),
                    ),
                    Container(
                      width: 233.w,
                      height: 162.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/full_week_accout_four_img2.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    )
                  ],
                ),
                Positioned(
                  right: 20.w,
                  child: Image.asset(
                    'assets/images/full_week_accout_four_img3.webp',
                    width: 56.w,
                    height: 54.h,
                    fit: BoxFit.fill,
                  ),
                )
              ],
            ),
          )),
    );
  }

  /// 第五页
  Widget _buildFifthPage() {
    return Container(
      width: double.infinity,
      height: 605.h,
      margin: EdgeInsets.only(top: 1.h),
      padding: EdgeInsets.only(top: 70.h, left: 50.w, right: 60.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/full_week_accout_book_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Obx(() => Opacity(
            opacity: state.fifthPageOpacity.value,
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 16.h),
                  height: 30.h,
                  width: 79.w,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Image.asset(
                          'assets/images/full_week_accout_hr1.webp',
                          width: 77.w,
                          height: 20.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Text(
                        '未来很长',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: ColorUtil.color_815C60,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'jcytFont',
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 18.h),
                  height: 30.h,
                  width: 185.w,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Image.asset(
                          'assets/images/full_week_accout_hr2.webp',
                          width: 183.w,
                          height: 20.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Text(
                        '我想和你们一起度过',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: ColorUtil.color_815C60,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'jcytFont',
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: 231.w,
                  height: 199.h,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(top: 20.h),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          'assets/images/full_week_accout_five_img1.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Text(
                    '春来夏往\n秋收冬藏\n我们来日方长',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: ColorUtil.color_815C60,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'jcytFont',
                        height: 1.8),
                  ),
                ),
                Container(
                  width: 242.w,
                  height: 133.h,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(top: 8.h),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          'assets/images/full_week_accout_five_img2.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                )
              ],
            ),
          )),
    );
  }

  /// 第一页翻页按钮
  Widget _buildFirstPageTurningButton() {
    return Visibility(
      visible: state.currentPage.value == 0,
      child: GestureDetector(
          child: Opacity(
            opacity: state.firstButOpacity.value,
            child: Image.asset(
              'assets/images/full_week_accout_page_turning.webp',
              width: 101.w,
              height: 57.h,
              fit: BoxFit.fill,
            ),
          ),
          onTap: () {
            if(state.firstButOpacity.value == 1){
              logic.onClickPageTurning(0);
            }
          }),
    );
  }

  /// 第二页翻页按钮
  Widget _buildSecondPageTurningButton() {
    return Visibility(
      visible: state.currentPage.value == 1,
      child: GestureDetector(
        child: Opacity(
          opacity: state.secondButOpacity.value,
          child: Image.asset(
            'assets/images/full_week_accout_page_turning.webp',
            width: 101.w,
            height: 57.h,
            fit: BoxFit.fill,
          ),
        ),
        onTap: () {
          if(state.secondButOpacity.value == 1){
            logic.onClickPageTurning(1);
          }
        },
      ),
    );
  }

  /// 第三页翻页按钮
  Widget _buildThirdPageTurningButton() {
    return Visibility(
      visible: state.currentPage.value == 2,
      child: GestureDetector(
        child: Obx(() => Opacity(
              opacity: state.thirdButOpacity.value,
              child: Image.asset(
                'assets/images/full_week_accout_page_turning.webp',
                width: 101.w,
                height: 57.h,
                fit: BoxFit.fill,
              ),
            )),
        onTap: () {
          if(state.thirdButOpacity.value == 1){
            logic.onClickPageTurning(2);
          }
        },
      ),
    );
  }

  /// 第四页翻页按钮
  Widget _buildFourthPageTurningButton() {
    return Visibility(
      visible: state.currentPage.value == 3,
      child: GestureDetector(
        child: Obx(() => Opacity(
              opacity: state.fourthButOpacity.value,
              child: Image.asset(
                'assets/images/full_week_accout_page_turning.webp',
                width: 101.w,
                height: 57.h,
                fit: BoxFit.fill,
              ),
            )),
        onTap: () {
          if(state.fourthButOpacity.value == 1){
            logic.onClickPageTurning(3);
          }
        },
      ),
    );
  }

  /// 第五页翻页按钮
  Widget _buildFifthPageTurningButton() {
    return Visibility(
      visible: state.currentPage.value == 4,
      child: GestureDetector(
        child: Obx(() => Opacity(
              opacity: state.fifthButOpacity.value,
              child: Image.asset(
                'assets/images/full_week_accout_page_turning.webp',
                width: 101.w,
                height: 57.h,
                fit: BoxFit.fill,
              ),
            )),
        onTap: () {
          if(state.fifthButOpacity.value == 1){
            logic.onClickCloseBook();
          }
        },
      ),
    );
  }

  /// 笔图片布局
  Widget _buildPenImageLayout(){
    return Positioned(
      left: 22.w,
      bottom: 65.h,
      child: Image.asset(
        'assets/images/full_week_accout_pen.webp',
        width: 300.w,
        height: 38.h,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 翻页动画
  Widget _buildPageTurningAnimation(){
    return Obx(() => Visibility(
      visible: state.isClickPageTurning.value,
      maintainAnimation: true,
      maintainState: true,
      child: LottieBuilder.asset(
        controller: state.pageTurningAnimationController,
        "assets/lottie/already_week/page_turning/data.json",
        width: double.infinity,
        height: 605.h,
        repeat: false,
        fit: BoxFit.fill,
      ),
    ));
  }

  /// 关书动画
  Widget _buildCloseBookAnimation(){
    return Container(
      margin: EdgeInsets.only(top: state.statusBarHeight.value + 44.h),
      child: Obx(() => Visibility(
        visible: state.isClickCloseBook.value,
        child: LottieBuilder.asset(
          "assets/lottie/already_week/close_book/data.json",
          width: double.infinity,
          height: 605.h,
          repeat: false,
          fit: BoxFit.fill,
        ),
      )),
    );
  }
}
