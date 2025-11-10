import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../app.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../event/home_refresh_event.dart';
import 'qa_grading_papers_complete_logic.dart';
import 'qa_grading_papers_complete_state.dart';

/// Mika你问我猜阅卷完成
class QaGradingPapersCompletePage extends StatelessWidget {
  QaGradingPapersCompletePage({Key? key}) : super(key: key);

  final QaGradingPapersCompleteLogic logic =
      Get.put(QaGradingPapersCompleteLogic());
  final QaGradingPapersCompleteState state =
      Get.find<QaGradingPapersCompleteLogic>().state;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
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
                      titleImg: 'assets/images/tacit_appbar_qa_img.png',
                      rightType: 2,
                      paddingTop: MediaQuery.of(context).padding.top,
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Screenshot(
                                  controller: state.screenshotController,
                                  child: Stack(
                                    children: [
                                      Obx(() => null != state.completeBean.value
                                          ? Column(
                                        children: [
                                          _buildComplete(),
                                          _buildTestPaper(context),
                                        ],
                                      )
                                          : Container()),
                                    ],
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(top: 50.h),
                                  child: Obx(() => null != state.completeBean.value ? Image.asset(
                                    'assets/images/qa_wc_bom.png',
                                    fit: BoxFit.fill,
                                  ) : Container()),
                                )
                              ],
                            )),
                      ),
                    )
                  ],
                ),
                Positioned(
                  bottom: 150.h,
                  right: 0,
                  child: GestureDetector(
                    child: Image.asset(
                      'assets/images/separate_share_img.png',
                      width: 50.w,
                      height: 62.h,
                      fit: BoxFit.fill,
                    ),
                    onTap: () {
                      logic.onScreenShot();
                    },
                  ),
                )
              ],
            ),
          ),
        ),
        onWillPop: () async {
          return true;
        });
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

  /// 考试卷
  Widget _buildTestPaper(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 2, left: 18, right: 18),
      padding: const EdgeInsets.only(top: 24, bottom: 14, left: 4),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/qa_main_bg2.png'),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.topCenter,
      child: Row(
        children: [
          Image.asset(
            'assets/images/qa_mfx_img.png',
            fit: BoxFit.fill,
          ),
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: Obx(() => null != state.completeBean.value
                  ? ListView.builder(
                      shrinkWrap: true, // 关键属性：使ListView高度自适应内容
                      physics: const NeverScrollableScrollPhysics(), // 禁止滚动
                      itemBuilder: (context, index) {
                        return _buildTestPaperItem(index);
                      },
                      itemCount:
                          state.completeBean.value?.questions?.length ?? 0,
                    )
                  : Container()),
            ),
          )
        ],
      ),
    );
  }

  /// 题目
  Widget _buildTestPaperItem(int index) {
    return Container(
      margin: const EdgeInsets.only(left: 10, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            state.completeBean.value!.questions![index].question!,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: ColorUtil.color_845D5B),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                state.completeBean.value?.questions?[index].options?[
                        state.completeBean.value?.answerIndex?[index] ??
                            0 // 提供默认值
                        ] ??
                    '',
                style:
                    TextStyle(fontSize: 12.sp, color: ColorUtil.color_A5908F),
              ),
              logic.isCorrect(index)
                  ? Image.asset(
                      'assets/images/qa_correct_img.png',
                      width: 44.w,
                      height: 26.h,
                      fit: BoxFit.fill,
                    )
                  : Image.asset(
                      'assets/images/qa_wrong_img.png',
                      width: 44.w,
                      height: 26.h,
                      fit: BoxFit.fill,
                    )
            ],
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 2),
            child: Text(
              logic.isCorrect(index)
                  ? ""
                  : "正确答案：${state.completeBean.value!.questions![index].options![state.completeBean.value!.questions![index].answerIndex!]}",
              style: TextStyle(
                fontSize: 11.sp,
                color: ColorUtil.color_E05958,
                fontFamily: 'pingfangFont',
              ),
            ),
          ),
          Visibility(
            visible: state.completeBean.value!.questions!.length - 1 == index
                ? false
                : true,
            child: Container(
              width: 285.w,
              height: 0.6.h,
              margin: const EdgeInsets.only(bottom: 8, top: 4),
              color: ColorUtil.color_999999,
            ),
          ),
          SizedBox(
            height: 8.h,
          )
        ],
      ),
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
                        '发起人：${logic.userCenter.user?.other_user?.code != state.completeBean.value?.userCode ? logic.userCenter.user?.name : logic.userCenter.user?.other_user?.name}',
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
                        '答卷方：${logic.userCenter.user?.other_user?.code != state.completeBean.value?.userCode ? logic.userCenter.user?.other_user?.name : logic.userCenter.user?.name}',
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
                _returnScoreNum(state.completeBean.value!.score.toString())
              ],
            ),
          ),
          _returnScoreImg(state.completeBean.value!.score.toString())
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
