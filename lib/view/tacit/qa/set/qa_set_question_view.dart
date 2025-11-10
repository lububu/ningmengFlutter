import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';

import '../../../../bean/tacit_questions_single_bean.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../route/Routes.dart';
import '../widget/SnakeMotionWidget.dart';
import 'qa_set_question_logic.dart';
import 'qa_set_question_state.dart';

/// Mika你问我猜出题
class QaSetQuestionPage extends StatelessWidget {
  QaSetQuestionPage({Key? key}) : super(key: key);

  final QaSetQuestionLogic logic = Get.put(QaSetQuestionLogic());
  final QaSetQuestionState state = Get.find<QaSetQuestionLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage('assets/images/qa_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            MyAppBar(
              context,
              false,
              titleImg: 'assets/images/tacit_appbar_qa_img.png',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
            Expanded(
              child: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 50.w,
                        height: 38.w,
                        margin: const EdgeInsets.only(top: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_tx.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Obx(() => Text(
                          '${state.subjectIndex.value + 1}/${state.questionsList.value.length}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7D565B),
                        )),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            width: 64.w,
                            height: 8.h,
                            decoration: BoxDecoration(
                              color: ColorUtil.color_FAD6B4,
                              borderRadius: BorderRadius.all(Radius.circular(4)),
                            ),
                          ),
                          Text(
                            '（考考Ta）',
                            style: TextStyle(
                                fontSize: 13.sp, color: ColorUtil.color_7C565B),
                          )
                        ],
                      ),
                      _buildSubject(),
                      Obx(() => _buildAnswer()),
                      _buildBtn()
                    ],
                  ),
                  _buildMask(),
                  _buildPenAnimation()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 题目
  Widget _buildSubject() {
    return GestureDetector(
      child: Stack(
        children: [
          Container(
              width: double.infinity,
              height: 116.h,
              margin: const EdgeInsets.only(top: 8, left: 20, right: 20),
              padding: const EdgeInsets.only(left: 48, right: 48, bottom: 12),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/subject_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.center,
              child: Obx(
                    () => Text(
                  state.questionsList.isNotEmpty
                      ? state.questionsList[state.subjectIndex.value]
                      .question ??
                      ''
                      : '',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorUtil.color_845D5B),
                ),
              )),
          // 编辑
          Positioned(
            right: 30,
            top: 18,
            child: Image.asset(
              'assets/images/qa_edit_img.png',
              width: 34.w,
              height: 34.h,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.qaEditQuestion,
            parameters: {"subjectIndex": "${state.subjectIndex.value}"},
            arguments: state.questionsList[state.subjectIndex.value])
            ?.then((value) {
          if (value != null) {
            logic.upEditQuestion(value['returnEditQuestion']);
          }
        });
      },
    );
  }

  /// 答案
  Widget _buildAnswer() {
    return Expanded(
      child: PageView.builder(
        itemBuilder: (context, pageIndex) {
          return Center(
            child: Container(
              width: double.infinity,
              height: 400.h,
              margin: const EdgeInsets.only(top: 10, left: 5, right: 5),
              padding: const EdgeInsets.only(left: 30, right: 30, top: 28),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/subject_list_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    '选择答案，考验ta和你的默契吧~',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_7C565B,
                    ),
                  ),
                  SizedBox(height: 8.h,),
                  Expanded(
                    child: SingleChildScrollView(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            child: Container(
                              margin: EdgeInsets.only(top: index == 0 ? 0 : 2),
                              child: Stack(
                                children: [
                                  Transform(
                                    alignment: Alignment.center,
                                    transform: Matrix4.identity()
                                      ..scale(index % 2 == 1 ? -1.0 : 1.0, 1.0),
                                    child: Container(
                                      width: double.infinity,
                                      height: 70.h,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(state
                                              .questionsList[pageIndex]
                                              .answerIndex ==
                                              index
                                              ? 'assets/images/slices_y.png'
                                              : 'assets/images/slices_n.png'),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 70.h,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 12, right: 12),
                                    child: Text(
                                      state.questionsList[pageIndex].options![index],
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: ColorUtil.color_7D565B,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'pingfangFont',
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            onTap: () {
                              logic.setAnswer(pageIndex, index);

                              print(state.questionsList[pageIndex]);
                            },
                          );
                        },
                        itemCount: state.questionsList[pageIndex].options?.length,
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
        itemCount: state.questionsList.length,
        onPageChanged: (index) {
          state.subjectIndex.value = index;
        },
        controller: state.pageController,
      ),
    );
  }

  /// 底部按钮
  Widget _buildBtn() {
    return Stack(
      children: [
        Container(
          margin:
          const EdgeInsets.only(top: 44, left: 28, right: 28, bottom: 36),
          child: Row(
            children: [
              // 刷新题
              GestureDetector(
                child: Container(
                  width: 54.w,
                  height: 54.h,
                  margin: EdgeInsets.only(right: 6.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/qa_set_refresh.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                onTap: () {
                  logic.doHttpGetRandomTacitQuestion();
                },
              ),
              // 确认出题
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (logic.isAllAnswer()) {
                      logic.doHttpConfirmTacitQuestions();
                    } else {
                      MyToastUtil.showFormalToast('请选择所有的答案哦');
                    }
                  }.myThrottle(milliseconds: 3000),
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      Obx(() => Container(
                        width: double.infinity,
                        height: 54.h,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(logic.isAllAnswer()
                                ? 'assets/images/qa_set_img_y.png'
                                : 'assets/images/qa_set_img_n.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '确认出题',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                      )),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        Positioned(
          right: 48,
          top: 10,
          child: Image.asset(
            'assets/images/qa_img1.png',
            width: 62.w,
            height: 102.h,
            fit: BoxFit.fill,
          ),
        )
      ],
    );
  }

  /// 画笔遮罩
  Widget _buildMask() {
    return Obx(
          () => Visibility(
        visible: (state.penMoveStepToShow1.value == true &&
            state.penMoveStepToShow2.value == true &&
            state.penMoveStepToShow3.value == true &&
            state.penMoveStepToShow4.value == true &&
            state.penMoveStepToShow5.value == true)
            ? false
            : true,
        child: Column(
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: state.penMoveStepToShowOpacity1.value,
              curve: Curves.ease,
              child: Container(
                width: double.infinity,
                height: 38.h,
                margin: const EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/qa_dh1.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: state.penMoveStepToShowOpacity2.value,
              curve: Curves.ease,
              child: Container(
                width: double.infinity,
                height: 116.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/qa_dh2.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: state.penMoveStepToShowOpacity3.value,
              curve: Curves.ease,
              child: Container(
                width: double.infinity,
                height: 400.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/qa_dh3.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            Expanded(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: state.penMoveStepToShowOpacity4.value,
                curve: Curves.ease,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/qa_dh4.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 画笔动画
  Widget _buildPenAnimation() {
    return Obx(() => Visibility(
        visible: (state.penMoveStepToShow1.value == true &&
            state.penMoveStepToShow2.value == true &&
            state.penMoveStepToShow3.value == true &&
            state.penMoveStepToShow4.value == true &&
            state.penMoveStepToShow5.value == true)
            ? false
            : true,
        child: Container(
          width: double.infinity,
          height: 700.h,
          color: Colors.transparent,
          margin: const EdgeInsets.only(top: 20),
          child: const SnakeMotionWidget(
            targetOffset: Offset(200, 500), // 最终目标位置
          ),
        )));
  }
}
