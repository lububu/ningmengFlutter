import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:mika/view/dayqa/mainy/widget/count_down_widget.dart';

import '../../../app.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../event/home_refresh_event.dart';
import '../../../route/Routes.dart';
import '../../../utils/utils.dart';
import '../widget/TearingAnimationToHave.dart';
import 'day_qa_main_have_logic.dart';
import 'day_qa_main_have_state.dart';

/// 问答首页-已领取
class DayQaMainHavePage extends StatelessWidget {
  DayQaMainHavePage({Key? key}) : super(key: key);

  final DayQaMainHaveLogic logic = Get.put(DayQaMainHaveLogic());
  final DayQaMainHaveState state = Get
      .find<DayQaMainHaveLogic>()
      .state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, result) {
          if (didPop) return;
          if (state.source.value == "remind") {
            App.eventBus.fire(GreetCloseEvent());
          }
          Get.back();
        },
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/day_qa_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  MyAppBar(
                    context,
                    false,
                    title: 'Mika问答',
                    rightType: 2,
                    paddingTop: MediaQuery
                        .of(context)
                        .padding
                        .top,
                    onLeftClick: () {
                      if (state.source.value == "remind") {
                        App.eventBus.fire(GreetCloseEvent());
                      }
                      Get.back();
                    },
                  ),
                  if (state.showRecommend.value)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10.w,
                      children: [
                        Image.asset(assetPath("recommend_star_icon.webp"),
                            width: 15.w, height: 15.w, fit: BoxFit.fill),
                        Text(
                          "热门推荐",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 11.sp, color: ColorUtil.color_845D5B),
                        ),

                        ///镜像图片
                        Transform(
                            transform: Matrix4.identity()
                              ..translate(15.w)
                              ..rotateY(pi),
                            child: Image.asset(
                                assetPath("recommend_star_icon.webp"),
                                width: 15.w, height: 15.w, fit: BoxFit.fill),
                            ),

                      ],
                    ),
                  Expanded(
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: Obx(() =>
                          EasyRefresh(
                            controller: state.easyRefreshController,
                            header: ClassicHeader(
                              processingText: '刷新ing~',
                              readyText: '刷新ing~',
                              processedText: '刷新完成~',
                              showMessage: false,
                              armedText: '刷新ing~',
                              dragText: '刷新ing~',
                              textStyle: TextStyle(
                                color: ColorUtil.color_54342F.withAlpha(125),
                              ),
                              iconTheme: IconThemeData(
                                  color: ColorUtil.color_54342F.withAlpha(125)),
                              succeededIcon: const Icon(null),
                            ),
                            footer: ClassicFooter(
                              processedText: "到底啦~",
                              showMessage: false,
                              noMoreIcon: const Icon(null),
                              readyText: '加载ing~',
                              processingText: '加载ing~',
                              textStyle: TextStyle(
                                color: ColorUtil.color_54342F.withAlpha(125),
                              ),
                              iconTheme: IconThemeData(
                                  color: ColorUtil.color_54342F.withAlpha(125)),
                            ),
                            onRefresh: () async {
                              logic.onRefresh();
                            },
                            onLoad: () async {
                              logic.onLoad();
                            },
                            child: CustomScrollView(
                              controller: state.scrollController,
                              slivers: [
                                SliverToBoxAdapter(
                                  child: _returnTopItem(),
                                ),
                                SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                        (context, index) => _buildItem(index),
                                    childCount: state.qaList.value.length,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ),
                  )
                ],
              ),
            ),
            _buildFloatImg()
          ],
        ),
      ),
    );
  }

  /// 倒计时
  Widget _buildCountDown() {
    return CountDownWidget(
        startTime: state.nowDate.value,
        endTime: state.nextTime.value,
        onEnd: () {
          state.showTopWidgetType.value = 0;
        });
  }

  /// 领取问答
  Widget _buildGet() {
    return const TearingAnimationToHave();
  }

  /// 问答item
  Widget _buildItem(int index) {
    return GestureDetector(
      child: Container(
        margin: EdgeInsets.only(
            top: 5,
            left: isShowTopItem() ? 24 : 14,
            right: isShowTopItem() ? 24 : 14),
        width: double.infinity,
        height: 97.w,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(logic.getBgImge(index)),
            fit: BoxFit.contain,
          ),
        ),
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            Visibility(
              visible: logic.getAnswerState(index) == 3 ? false : true,
              child: Positioned(
                right: 32,
                child: Image.asset(
                  'assets/images/day_hava_item4.png',
                  width: 248.w,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 48.w,
                  height: 36.w,
                  margin: const EdgeInsets.only(left: 30),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/day_wd_img2.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Text(
                    'day${state.qaList.value.length - index}',
                    style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  width: 180.w,
                  margin: const EdgeInsets.only(left: 8, right: 8),
                  child: Text(
                    state.qaList.value[index].question?.title ?? '',
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B),
                  ),
                ),
                SizedBox(
                  width: 48.w,
                  height: 36.w,
                )
              ],
            )
          ],
        ),
      ),
      onTap: () {
        Get.toNamed(Routes.dayQaAnswer, arguments: {
          "dayStr": "day${state.qaList.value.length - index}",
          "questionId": state.qaList.value[index].question!.id!.toString(),
        })?.then((value) {
          logic.doHttpToDayQuestionsList();
        });
      },
    );
  }

  /// 底部浮动图片
  Widget _buildFloatImg() {
    return Positioned(
      bottom: 0,
      child: Container(
        width: 376.w,
        height: 110.w,
        alignment: Alignment.bottomCenter,
        padding: const EdgeInsets.only(bottom: 16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ColorUtil.color_30ffffff, Colors.white],
          ),
          image: DecorationImage(
            image: AssetImage('assets/images/day_hava_img4.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Obx(() =>
            Text(
              logic.bomText(),
              style: TextStyle(
                color: ColorUtil.color_A9958F,
                fontSize: 12.sp,
              ),
            )),
      ),
    );
  }

  /// 根据不同的状态返回头部对应的Widget
  Widget _returnTopItem() {
    if (state.status.value == 1) {
      return Container();
    } else {
      if (state.showTopWidgetType.value == 0) {
        return _buildGet();
      } else if (state.showTopWidgetType.value == 1) {
        return _buildCountDown();
      } else {
        return Container();
      }
    }
  }

  /// 头部是显示Widget
  bool isShowTopItem() {
    if (state.status.value == 1) {
      return false;
    } else {
      if (state.showTopWidgetType.value == 0) {
        return true;
      } else if (state.showTopWidgetType.value == 1) {
        return true;
      } else {
        return false;
      }
    }
  }
}
