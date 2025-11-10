import 'package:drawing_animation/drawing_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import 'painting_complete_logic.dart';
import 'painting_complete_state.dart';

/// 你画我猜阅卷完成页
class PaintingCompletePage extends StatelessWidget {
  PaintingCompletePage({Key? key}) : super(key: key);

  final PaintingCompleteLogic logic = Get.put(PaintingCompleteLogic());
  final PaintingCompleteState state = Get.find<PaintingCompleteLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/qa_bg_new.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                MyAppBar(
                  context,
                  false,
                  titleImg: 'assets/images/tacit_appbar_draw_img.png',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildComplete(),
                        _buildTestPaper(context),
                        _returnScoreImgBg()
                      ],
                    ),
                  ),
                )
              ],
            ),
            Positioned(
              bottom: 60,
              right: 0,
              child: GestureDetector(
                child: Image.asset(
                  'assets/images/separate_share_img.png',
                  width: 50.w,
                  height: 62.h,
                  fit: BoxFit.fill,
                ),
                onTap: () {
                  logic.onShowShare();
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 完成
  Widget _buildComplete() {
    return Stack(
      alignment: Alignment.center,
      children: [
        _buildTestPaperComplete(),
        Container(
            width: double.infinity,
            height: 46.h,
            margin: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_wc_new.png'),
                fit: BoxFit.fill,
              ),
            ))
      ],
    );
  }

  /// 阅卷完成
  Widget _buildTestPaperComplete() {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 18),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 105.h,
            margin: const EdgeInsets.only(top: 26, bottom: 16),
            padding: const EdgeInsets.only(left: 28, right: 28),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_bg_3.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 170.w,
                      child: Text(
                        '发起人：${logic.getQuestionSetUserName()}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'pingfangFont',
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Container(
                      width: 170.w,
                      child: Text(
                        '答卷方：${logic.getQuestionAnswerUserName()}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'pingfangFont',
                        ),
                      ),
                    )
                  ],
                ),
                Obx(() => _returnScoreNum("${state.currentScore.value}"))
              ],
            ),
          ),
          Obx(() => _returnScoreImg("${state.currentScore.value}"))
        ],
      ),
    );
  }

  /// 考试卷
  Widget _buildTestPaper(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Obx(() => ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(
                        left: 18, right: 18, bottom: index == 2 ? 10.h : 10),
                    padding: const EdgeInsets.only(
                        top: 22, bottom: 30),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/qa_main_bg2.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.only(
                              left: 30, right: 30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.pictureQuestions.length > 1
                                    ? '第${index + 1}题:    ${state.pictureQuestions[index].question}'
                                    : '${state.pictureQuestions[index].question}',
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700),
                              ),
                              SizedBox(
                                height: 12.h,
                              ),
                              Wrap(
                                children: _buildWrapList(index),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 14.h,left: 30, right: 30),
                          child: Obx(() => Visibility(
                                visible: state.pictureQuestions[index].showTip!,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/draw_wc_img.png',
                                      fit: BoxFit.fill,
                                    ),
                                    Container(
                                      width: 200.w,
                                      height: 44.h,
                                      margin: EdgeInsets.only(bottom: 26.h),
                                      child: Stack(
                                        children: [
                                          Container(
                                            width: 200.w,
                                            height: 36.h,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                    'assets/images/draw_wc_tip1.png'),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              state.pictureQuestions[index]
                                                      .answers!
                                                      .contains(state
                                                          .pictureQuestions[
                                                              index]
                                                          .question)
                                                  ? '这题能对全靠我的聪明才智喔'
                                                  : '提醒你了都不会，大笨蛋',
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color:
                                                      ColorUtil.color_7C565B),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 0,
                                            child: Image.asset(
                                              'assets/images/draw_wc_tip2.png',
                                              fit: BoxFit.fill,
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              )),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRect(
                              child: Container(
                                width: 284.w,
                                height: 284.h,
                                alignment: Alignment.center,
                                margin: EdgeInsets.only(top: 20.h),
                                decoration: BoxDecoration(
                                  color: ColorUtil.color_FAFAFA,
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: state.allPaths.length > index &&
                                    state.allPaths[index].isNotEmpty
                                    ? Transform.scale(
                                  scale: 0.65,
                                  child: Container(
                                    width: 284.w,
                                    height: 284.h,
                                    alignment: Alignment.center,
                                    child: AnimatedDrawing.paths(
                                      debug: DebugOptions(
                                          showViewPort: false,
                                          showBoundingBox: false),
                                      state.allPaths[index],
                                      paints: state.allPaints[index],
                                      controller: state.drawingController,
                                      lineAnimation: LineAnimation.oneByOne,
                                      scaleToViewport: false,
                                      width: 226.w,
                                      height: 174.h,
                                    ),
                                  ),
                                )
                                    : const SizedBox(),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Positioned(
                    left: 14.w,
                    child: Image.asset(
                      'assets/images/painting_complete_img.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              );
            },
            itemCount: state.pictureQuestions.length,
          )),
    );
  }

  /// 回答列表
  List<Widget> _buildWrapList(int index) {
    List<Widget> wrapList = [];

    wrapList.add(Text(
      "Ta回答:    ",
      style: TextStyle(
        fontSize: 16.sp,
        color: ColorUtil.color_7C565B,
        fontWeight: FontWeight.w700,
      ),
    ));

    for (var answer in state.pictureQuestions[index].answers!) {
      wrapList.add(Container(
        padding: EdgeInsets.only(top: 2.h, bottom: 1.h),
        margin: EdgeInsets.only(right: 12.w),
        decoration: const BoxDecoration(
          border: Border(
              bottom: BorderSide(width: 1, color: ColorUtil.color_30707070)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              answer,
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_918B86,
              ),
            ),
            SizedBox(width: 4.w),
            Image.asset(
              answer != state.pictureQuestions[index].question
                  ? 'assets/images/painting_complete_cuo.png'
                  : 'assets/images/painting_complete_dui.png',
              width: 12.w, // 指定宽度
              height: 12.h, // 指定高度
              fit: BoxFit.contain,
            )
          ],
        ),
      ));
    }

    return wrapList;
  }

  /// 底部图片
  Widget _returnScoreImgBg() {
    return Column(
      children: [
        SizedBox(
          height: 36.h,
        ),
        Image.asset(
          'assets/images/qa_wc_bom.png',
          fit: BoxFit.fill,
        ),
        SizedBox(
          height: 36.h,
        ),
      ],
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
      right: 0,
      top: 20,
      child: Image.asset(
        imgStr,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 成绩分数
  Widget _returnScoreNum(String score) {
    var scoreWidget;
    if ((int.tryParse(score) ?? 0) > 0) {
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
}
