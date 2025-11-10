import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/diary_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/date_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/view/diary/calendar/calendar_view.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../app.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../event/home_refresh_event.dart';
import '../../../route/Routes.dart';
import '../../../utils/text_input_limit.dart';
import '../../../utils/utils.dart';
import 'details_diary_logic.dart';
import 'details_diary_state.dart';

/// 日记详情页
class DetailsDiaryPage extends StatelessWidget {
  DetailsDiaryPage({Key? key}) : super(key: key);

  final DetailsDiaryLogic logic = Get.put(DetailsDiaryLogic());
  final DetailsDiaryState state = Get.find<DetailsDiaryLogic>().state;

  @override
  Widget build(BuildContext context) {
    // return Obx(() => state.fromCalendar.value == true ? buildDiaryGridView() : buildOtherLayout());
    return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: buildDiaryGridView());
  }

  /// 日历Gridview过来的布局
  Widget buildDiaryGridView() {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: state.statusBarHeight.value + 44.h + 8.h),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/diary_detalis_bg_img.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            resizeToAvoidBottomInset: true,
            body: GestureDetector(
              child: Stack(
                children: [
                  Obx(() => state.diaryList.value.length != 0
                      ? SmartRefresher(
                          enablePullDown: true,
                          enablePullUp: true,
                          physics: const BouncingScrollPhysics(),
                          header: CustomHeader(
                            builder:
                                (BuildContext context, RefreshStatus? mode) {
                              Widget body;
                              if (mode == RefreshStatus.idle) {
                                body = Text(
                                  "下拉加载更多",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              } else if (mode == RefreshStatus.refreshing) {
                                body = Text(
                                  "加载ing~",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              } else if (mode == RefreshStatus.canRefresh) {
                                body = Text(
                                  "松手加载更多",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              } else {
                                body = Text(
                                  "到顶啦~",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              }
                              return Container(
                                height: 55.0,
                                child: Center(child: body),
                              );
                            },
                          ),
                          footer: CustomFooter(
                            builder: (BuildContext context, LoadStatus? mode) {
                              Widget body;
                              if (mode == LoadStatus.idle) {
                                body = Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.autorenew,
                                        color: Color(0x7F54342F),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        "上拉加载更多",
                                        style: TextStyle(
                                          color: ColorUtil.color_54342F
                                              .withAlpha(125),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ]);
                              } else if (mode == LoadStatus.loading) {
                                body = Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 20.w,
                                        height: 20.h,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: ColorUtil.color_54342F
                                              .withAlpha(125),
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        "加载ing~",
                                        style: TextStyle(
                                          color: ColorUtil.color_54342F
                                              .withAlpha(125),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ]);
                              } else if (mode == LoadStatus.failed) {
                                body = Text(
                                  "加载失败，松开重试",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              } else if (mode == LoadStatus.canLoading) {
                                body = Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Transform.rotate(
                                        angle: 3.14, // 180度
                                        child: Icon(
                                          Icons.autorenew,
                                          color: ColorUtil.color_54342F
                                              .withAlpha(125),
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        "松手加载更多",
                                        style: TextStyle(
                                          color: ColorUtil.color_54342F
                                              .withAlpha(125),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ]);
                              } else {
                                body = Text(
                                  "到底啦~",
                                  style: TextStyle(
                                    color:
                                        ColorUtil.color_54342F.withAlpha(125),
                                    fontSize: 14.sp,
                                  ),
                                );
                              }
                              return Container(
                                height: 55.0,
                                child: Center(child: body),
                              );
                            },
                          ),
                          controller: state.refreshControllerToDiaryGridView,
                          onRefresh: logic.onPullDown,
                          onLoading: logic.onPullUp,
                          child: state.diaryList.value.length != 0
                              ? CustomScrollView(
                                  slivers: [
                                    SliverList(
                                      delegate: SliverChildBuilderDelegate(
                                        (BuildContext context, int index) {
                                          /*return GestureDetector(
                                            child: Container(
                                                margin: const EdgeInsets.only(
                                                    left: 16, right: 16),
                                                child: state
                                                            .diaryList
                                                            .value[index]
                                                            .userCode !=
                                                        logic.userCenter.user
                                                            ?.code
                                                    ? buildDiaryLeft(index)
                                                    : buildDiaryRight(index)),
                                            onTap: () {
                                              Get.offNamed(Routes.calendarPage, arguments: {"source": state.source.value});
                                            },
                                          );*/
                                          return Container(
                                              margin: const EdgeInsets.only(
                                                  left: 16, right: 16),
                                              child: state
                                                          .diaryList
                                                          .value[index]
                                                          .userCode !=
                                                      logic
                                                          .userCenter.user?.code
                                                  ? buildDiaryLeft(index)
                                                  : buildDiaryRight(index));
                                        },
                                        childCount:
                                            state.diaryList.value.length,
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    const Expanded(child: SizedBox()),
                                    Center(
                                      child: Image.asset(
                                          'assets/images/drip_detail_empty_img.png'),
                                    ),
                                    Container(
                                      child: Text(
                                        '什么也没有哟，去记录日常吧～',
                                        style: TextStyle(
                                            color: ColorUtil.color_846065,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                    SizedBox(height: 160.h),
                                    const Expanded(child: SizedBox()),
                                  ],
                                ),
                        )
                      : Column(
                          children: [
                            const Expanded(child: SizedBox()),
                            Center(
                              child: Image.asset(
                                  'assets/images/drip_detail_empty_img.png'),
                            ),
                            Container(
                              child: Text(
                                '什么也没有哟，去记录日常吧～',
                                style: TextStyle(
                                    color: ColorUtil.color_846065,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(height: 160.h),
                            const Expanded(child: SizedBox()),
                          ],
                        )),
                  Positioned(
                    bottom: 0,
                    child: buildBomInput(),
                  )
                ],
              ),
              onTap: () {
                logic.lossFocusNode();
              },
            ),
          ),
        ),
        Container(
          height: 44.h + 46.h,
          padding: EdgeInsets.only(
            top: 46.h,
            bottom: 8.h
          ),
          color: Colors.transparent,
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
                    'assets/images/back_img.webp',
                    width: 26.w,
                    height: 26.w,
                  ),
                ),
                onTap: () {
                  if (state.source.value == "remind") {
                    App.eventBus.fire(GreetCloseEvent());
                  }
                  Get.back();
                },
              ),
              Text(
                "心情日记",
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  color: ColorUtil.color_54342F,
                  decoration: TextDecoration.none,
                  fontFamily: 'jcytFont',
                ),
              ),
              GestureDetector(
                child: Container(
                  width: 100.w,
                  height: 44.h,
                  color: Colors.transparent,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(left: 18, right: 18),
                  child: Image.asset(
                    'assets/images/diary_details_right.png',
                  ),
                ),
                onTap: () {
                  Get.offNamed(Routes.calendarPage,
                      arguments: {"source": state.source.value});
                },
              )
            ],
          ),
        )
      ],
    );
  }

  /// 对方日记
  Widget buildDiaryLeft(int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(top: 20),
            child: Stack(
              children: [
                Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..scale(-1.0, 1.0),
                  child: Container(
                    child: Image.asset(
                      'assets/images/diary_details_right_new_bg1.webp',
                      width: double.infinity,
                      height: 40.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 16, bottom: 16),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/details_diary_bg1.png'),
                      //设置上下左右距离 拉伸
                      centerSlice: Rect.fromLTRB(90, 35, 91, 36),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 日期、头像
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            state.diaryList.value[index].getDay(),
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorUtil.color_54342F),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 4, left: 6),
                            child: Text(
                              state.diaryList.value[index].getYearMonth(),
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.normal,
                                  color: ColorUtil.color_54342F),
                            ),
                          ),
                          SizedBox(
                            width: 12.w,
                          ),
                          Expanded(
                              child: Dash(
                            direction: Axis.horizontal,
                            // 横向虚线
                            length: 150.w,
                            dashLength: 3,
                            dashThickness: 1,
                            dashColor: ColorUtil.color_D6D6D6,
                          )),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(38.w),
                            child: Image.network(
                              logic.userCenter.user?.other_user?.head ?? '',
                              width: 38.w,
                              height: 38.w,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, error, ss) {
                                return Image.asset(
                                  logic.userCenter.user?.otherDefaultHead() ??
                                      assetPath("default_head_2.webp"),
                                  width: 38.w,
                                  height: 38.w,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          )
                        ],
                      ),

                      // 心情
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            logic.getOherImg(state.diaryList.value[index].mood),
                            width: 46.w,
                            height: 46.h,
                          ),
                          Text(
                            state.diaryList[index].mood,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorUtil.color_54342F),
                          )
                        ],
                      ),

                      // 标题
                      Visibility(
                        visible: state.diaryList.value[index].name.isNotEmpty,
                        child: Container(
                          padding: const EdgeInsets.only(left: 6),
                          margin: const EdgeInsets.only(top: 16),
                          child: Text(
                            state.diaryList.value[index].name,
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_54342F,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),

                      // 内容
                      Visibility(
                        visible:
                            state.diaryList.value[index].content.isNotEmpty,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(top: 8),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: ColorUtil.color_F7F7F7,
                          ),
                          child: Text(
                            state.diaryList.value[index].content,
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: ColorUtil.color_54342F,
                                fontWeight: FontWeight.normal),
                          ),
                        ),
                      ),

                      // 图片
                      Visibility(
                        visible: state.diaryList.value[index].image.isNotEmpty,
                        child: GestureDetector(
                          /*child: Container(
                          width: 80.w,
                          height: 80.h,
                          margin: const EdgeInsets.only(top: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image:
                                NetworkImage(state.diaryList.value[index].image),
                                fit: BoxFit.cover),
                          ),
                        ),*/
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.w),
                              child: Image.network(
                                state.diaryList.value[index].image,
                              ),
                            ),
                          ),
                          onTap: () {
                            logic.toBigPicture(index);
                          },
                        ),
                      ),

                      // 评论
                      Visibility(
                        visible:
                            state.diaryList.value[index].comments.isNotEmpty,
                        child: buildDiaryComment(index),
                      ),
                      const SizedBox(height: 10),
                      //评论按钮
                      Row(
                        children: [
                          const Expanded(child: SizedBox()),
                          GestureDetector(
                            child: Container(
                              width: 33.w,
                              height: 33.h,
                              child: Image.asset(
                                'assets/images/diary_detalis_comment_img.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            onTap: () {
                              logic.commentFocusNode(index);
                            },
                          )
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// 自己日记
  Widget buildDiaryRight(int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(top: 20),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 1),
                  child: Image.asset(
                    'assets/images/diary_details_right_new_bg1.webp',
                    width: double.infinity,
                    height: 40.h,
                    fit: BoxFit.fill,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 16, bottom: 16),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/details_diary_bg1.png'),
                      centerSlice: Rect.fromLTRB(90, 35, 91, 36),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 日期、头像
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            state.diaryList.value[index].getDay(),
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorUtil.color_7C565B),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 4, left: 6),
                            child: Text(
                              state.diaryList.value[index].getYearMonth(),
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.normal,
                                  color: ColorUtil.color_7C565B),
                            ),
                          ),
                          SizedBox(
                            width: 12.w,
                          ),
                          Expanded(
                            child: Dash(
                              direction: Axis.horizontal,
                              // 横向虚线
                              length: 150.w,
                              dashLength: 3,
                              dashThickness: 1,
                              dashColor: ColorUtil.color_D6D6D6,
                            ),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(38.w),
                            child: Image.network(
                              logic.userCenter.user?.head ?? '',
                              width: 38.w,
                              height: 38.w,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, error, ss) {
                                return Image.asset(
                                  logic.userCenter.user?.defaultHead() ??
                                      assetPath("default_head_1.webp"),
                                  width: 38.w,
                                  height: 38.w,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          )
                        ],
                      ),

                      //心情
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            logic.getMyImg(state.diaryList.value[index].mood),
                            width: 46.w,
                            height: 46.h,
                          ),
                          Text(
                            state.diaryList.value[index].mood,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorUtil.color_54342F),
                          )
                        ],
                      ),

                      // 标题
                      Visibility(
                        visible: state.diaryList.value[index].name.isNotEmpty,
                        child: Container(
                          padding: const EdgeInsets.only(left: 6),
                          margin: const EdgeInsets.only(top: 16),
                          child: Text(
                            state.diaryList.value[index].name,
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),

                      // 内容
                      Visibility(
                        visible:
                            state.diaryList.value[index].content.isNotEmpty,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(top: 8),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: ColorUtil.color_F7F7F7,
                          ),
                          child: Text(
                            state.diaryList.value[index].content,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_7C565B,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),

                      // 图片
                      Visibility(
                        visible: state.diaryList.value[index].image.isNotEmpty,
                        child: GestureDetector(
                          /*child: Container(
                          width: 80.w,
                          height: 80.h,
                          margin: const EdgeInsets.only(top: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image:
                                NetworkImage(state.diaryList.value[index].image),
                                fit: BoxFit.cover),
                          ),
                        ),*/
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.w),
                              child: Image.network(
                                state.diaryList.value[index].image,
                              ),
                            ),
                          ),
                          onTap: () {
                            logic.toBigPicture(index);
                          },
                        ),
                      ),

                      // SizedBox(
                      //   height: 20.h,
                      // ),

                      // 评论
                      Visibility(
                        visible:
                            state.diaryList.value[index].comments.isNotEmpty,
                        child: buildDiaryComment(index),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Expanded(child: SizedBox()),
                          //评论
                          GestureDetector(
                            child: Container(
                              width: 33.w,
                              height: 33.h,
                              child: Image.asset(
                                'assets/images/diary_detalis_comment_img.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            onTap: () {
                              logic.commentFocusNode(index);
                            },
                          ),
                          const SizedBox(width: 12),
                          // 编辑
                          GestureDetector(
                            child: Container(
                              width: 33.w,
                              height: 33.h,
                              child: Image.asset(
                                'assets/images/diary_detalis_edit_img.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            onTap: () {
                              logic.toCreateDiary(index);
                            },
                          ),
                          const SizedBox(width: 12),
                          // 删除
                          GestureDetector(
                            child: Container(
                              width: 33.w,
                              height: 33.h,
                              child: Image.asset(
                                'assets/images/diary_detalis_delete_img.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            onTap: () {
                              logic.deleteDiary(index);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  /// 日记评论
  Widget buildDiaryComment(int index) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: ColorUtil.color_F7F7F7,
      ),
      child: Column(
        children: [
          Obx(
            () => ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(
                  left: 10, right: 10, bottom: 16, top: 0),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.diaryList.value[index].comments.length,
              itemBuilder: (context, commentIndex) {
                return Container(
                  // color: Colors.red,
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.diaryList.value[index].comments[commentIndex]
                                        .userCode !=
                                    logic.userCenter.user?.code
                                ? logic.userCenter.user?.other_user?.name ?? ''
                                : logic.userCenter.user?.name ?? '',
                            style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.normal,
                                color: ColorUtil.color_908585),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            DateUtil.getDate(state.diaryList.value[index]
                                .comments[commentIndex].time),
                            style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.normal,
                                color: ColorUtil.color_908585),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      SizedBox(
                        child: Text(
                          state.diaryList.value[index].comments[commentIndex]
                              .content,
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: ColorUtil.color_7C565B),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  /// 输入框
  Widget buildBomInput() {
    return Obx(() => Visibility(
          visible: state.isFocusNode.value,
          child: Container(
            constraints: BoxConstraints(
                maxWidth: state.screenWidth.value, minHeight: 70),
            padding: const EdgeInsets.only(left: 20, right: 20),
            color: Colors.white,
            alignment: Alignment.center,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_F7F7F7,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                        controller: state.commentController,
                        focusNode: state.commentFocusNode,
                        keyboardType: TextInputType.multiline,
                        maxLines: 3,
                        minLines: 1,
                        textInputAction: TextInputAction.done,
                        cursorColor: ColorUtil.color_F3A2CC,
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_54342F,
                            fontWeight: FontWeight.w500),
                        scrollPadding: EdgeInsets.zero,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        inputFormatters: <TextInputFormatter>[
                          LengthFormatter(300),
                          FilteringTextInputFormatter.singleLineFormatter
                        ],
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            state.commentLength.value = value.characters.length;
                          } else {
                            state.commentLength.value = 0;
                          }
                        },
                        onSubmitted: (value) {
                          logic.lossFocusNode();
                        }),
                  ),
                ),
                SizedBox(
                  width: 14.w,
                ),
                GestureDetector(
                  child: Obx(() => Container(
                        width: 70.w,
                        height: 36.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // color: state.commentLength.value == 0
                          //     ? ColorUtil.color_B5AAAA
                          //     : ColorUtil.color_F1A3C5,
                          // borderRadius: BorderRadius.circular(19),
                          image: DecorationImage(
                            image: AssetImage(state.commentLength.value == 0
                                ? 'assets/images/mine_feedback_send_btn_not_img.png'
                                : 'assets/images/mine_feedback_send_btn_yes_img.png'),
                            fit: BoxFit.fill,
                          ),
                        ),

                        // child: Text(
                        //   '发送',
                        //   style:
                        //       TextStyle(fontSize: 16.sp, color: Colors.white),
                        // ),
                      )),
                  onTap: () {
                    logic.commentDiarys();
                  },
                )
              ],
            ),
          ),
        ));
  }
}
