import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/act_answer_detail_result.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/widget/refresher/header/header_loading.dart';
import '../../../route/Routes.dart';
import 'performance_view_logic.dart';
import 'performance_view_state.dart';

/// 你演我猜布局
class PerformanceViewPage extends StatelessWidget {
  PerformanceViewPage({Key? key}) : super(key: key);

  final PerformanceViewLogic logic = Get.put(PerformanceViewLogic());
  final PerformanceViewState state = Get.find<PerformanceViewLogic>().state;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: Obx(() => state.tacitPerformBeanList.isNotEmpty
            ? SmartRefresher(
                controller: state.refreshController,
                enablePullDown: true,
                enablePullUp: true,
                header: ClassicHeader(
                  height: 45.0,
                  releaseText: '',
                  refreshingText: '',
                  completeText: '',
                  failedText: '',
                  idleText: '',
                  releaseIcon: HeaderLoadingWidget(),
                  completeIcon: HeaderLoadingWidget(),
                  idleIcon: HeaderLoadingWidget(),
                  refreshingIcon: HeaderLoadingWidget(),
                ),
                footer: const ClassicFooter(
                  height: 45.0,
                  loadStyle: LoadStyle.ShowAlways,
                  loadingText: '加载中~',
                  idleText: '',
                  failedText: '',
                  canLoadingText: '上拉加载更多~',
                  noDataText: '没有更多数据哦~',
                ),
                onRefresh: () async {
                  logic.onPerformRefresh();
                },
                onLoading: () async {
                  logic.onPerformLoad();
                },
                child: ListView.builder(
                    itemCount: state.tacitPerformBeanList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return returnItemWidget(index);
                    }),
              )
            : returnEmptyData()));
  }

  /// 返回对应的Item
  Widget returnItemWidget(int index) {
    final data = state.tacitPerformBeanList[index];
    Widget itemWidget = Container();
    if (data.status == 1) {
      itemWidget =
          buildCompleteItem((data?.score ?? 0).toString(), index, data);
    } else if (data.userCode == logic.userManager.user?.code) {
      itemWidget = buildWaitQuestions(index, data);
    } else {
      itemWidget = buildAnswerQuestions(index, data);
    }

    return GestureDetector(
      onTap: () {
        final id = data.id;
        if (data?.status == 0) {
          Get.toNamed(
            Routes.actAndGuess,
            arguments: data,
            parameters: {"needFresh": "true"},
          );
        } else if (data?.status == 1) {
          Get.toNamed(Routes.actAndGuessDetailResult, arguments: id);
        }
      },
      child: itemWidget,
    );
  }

  /// 完成回答item
  Widget buildCompleteItem(
      String score, int index, ActAnswerDetailResult data) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 24, right: 24, top: 6),
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                      top: 18, bottom: 18, left: 28, right: 28),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/tacit_dt_wd_bg.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.tacitPerformBeanList[index].createTime!
                                  .substring(0, 10),
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_A5908F),
                            ),
                            SizedBox(
                              height: 8.h,
                            ),
                            Container(
                              width: 170.w,
                              child: Text(
                                '发起人：${logic.getQuestionSetUserName(index)}',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            Container(
                              width: 170.w,
                              child: Text(
                                '答卷方：${logic.getQuestionAnswerUserName(index)}',
                                maxLines: 1,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700),
                              ),
                            )
                          ],
                        ),
                      ),
                      _returnScoreNum(score)
                    ],
                  ),
                ),
                _returnScoreImg(score)
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 去答题
  Widget buildAnswerQuestions(int index, ActAnswerDetailResult data) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 24, right: 24, top: 6),
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                      top: 18, bottom: 18, left: 28, right: 28),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/tacit_dt_wd_bg_new.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.tacitPerformBeanList[index].createTime!
                                  .substring(0, 10),
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_A5908F),
                            ),
                            SizedBox(
                              height: 8.h,
                            ),
                            Container(
                              width: 170.w,
                              child: Text(
                                '发起人：${logic.getQuestionSetUserName(index)}',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            Container(
                              width: 170.w,
                              child: Text(
                                '答卷方：${logic.getQuestionAnswerUserName(index)}',
                                maxLines: 1,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700),
                              ),
                            )
                          ],
                        ),
                      ),
                      Image.asset(
                        'assets/images/tacit_qdt_img.png',
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 14,
                  child: (data.status == 0)
                      ? Container(
                          width: 10.w,
                          height: 10.h,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/tacit_menu_red_img.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 对方未回答
  Widget buildWaitQuestions(int index, ActAnswerDetailResult data) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 24, right: 24, top: 6),
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                      top: 18, bottom: 18, left: 28, right: 28),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/tacit_dt_wd_bg_new.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.tacitPerformBeanList[index].createTime!
                                .substring(0, 10),
                            style: TextStyle(
                                fontSize: 12.sp, color: ColorUtil.color_A5908F),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Container(
                            width: 170.w,
                            child: Text(
                              '发起人：${logic.getQuestionSetUserName(index)}',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_845D5B,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          Container(
                            width: 170.w,
                            child: Text(
                              '答卷方：${logic.getQuestionAnswerUserName(index)}',
                              maxLines: 1,
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_845D5B,
                                  fontWeight: FontWeight.w700),
                            ),
                          )
                        ],
                      ),
                      Image.asset(
                        'assets/images/tacit_qby_img.png',
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 成绩图片
  Widget _returnScoreImg(String score) {
    var imgStr = '';
    switch (score) {
      case '100':
        imgStr = 'assets/images/qa_img_3.png';
        break;
      case '80':
        imgStr = 'assets/images/qa_img_4.png';
        break;
      case '60':
        imgStr = 'assets/images/qa_img_5.png';
        break;
      case '40':
        imgStr = 'assets/images/qa_img_6.png';
        break;
      default:
        imgStr = 'assets/images/qa_img_7.png';
        break;
    }
    return Positioned(
      right: 6,
      child: Image.asset(
        imgStr,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 成绩分数
  Widget _returnScoreNum(String score) {
    var scoreWidget;
    if (int.parse(score) > 0) {
      switch (score.length) {
        case 1:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 40),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score)),
                      fit: BoxFit.fitHeight,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 54,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
        case 2:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 40),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score.substring(0, 1))),
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score.substring(1, 2))),
                      fit: BoxFit.fitHeight,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 54,
                left: 8,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
        case 3:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 40),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num1.png',
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num0.png',
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num0.png',
                      fit: BoxFit.fitHeight,
                    )
                  ],
                ),
              ),
              Positioned(
                top: 54,
                left: 20,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
      }
    } else {
      scoreWidget = Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20, right: 40),
            child: Row(
              children: [
                Image.asset(
                  width: 20.w,
                  height: 60.h,
                  'assets/images/qa_score_num0.png',
                  fit: BoxFit.fitHeight,
                ),
              ],
            ),
          ),
          Positioned(
            top: 54,
            child: Image.asset(
              'assets/images/qa_score_num.png',
            ),
          )
        ],
      );
    }

    return scoreWidget;
  }

  /// 成绩分数图片
  String _returnScoreFractionImg(int num) {
    var imgStr = '';
    switch (num) {
      case 0:
        imgStr = 'assets/images/qa_score_num0.png';
        break;
      case 1:
        imgStr = 'assets/images/qa_score_num1.png';
        break;
      case 2:
        imgStr = 'assets/images/qa_score_num2.png';
        break;
      case 3:
        imgStr = 'assets/images/qa_score_num3.png';
        break;
      case 4:
        imgStr = 'assets/images/qa_score_num4.png';
        break;
      case 5:
        imgStr = 'assets/images/qa_score_num5.png';
        break;
      case 6:
        imgStr = 'assets/images/qa_score_num6.png';
        break;
      case 7:
        imgStr = 'assets/images/qa_score_num7.png';
        break;
      case 8:
        imgStr = 'assets/images/qa_score_num8.png';
        break;
      case 9:
        imgStr = 'assets/images/qa_score_num9.png';
        break;
    }
    return imgStr;
  }

  /// 空数据
  Widget returnEmptyData() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/mail_not_data.png',
          ),
          SizedBox(
            height: 12.h,
          ),
          Text(
            'mika什么也翻不到TVT',
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_846065,
                fontWeight: FontWeight.w700),
          )
        ],
      ),
    );
  }
}
