import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../route/Routes.dart';
import 'qa_main_logic.dart';
import 'qa_main_state.dart';

/// Mika你问我猜首页
class QaMainPage extends StatelessWidget {
  QaMainPage({Key? key}) : super(key: key);

  final QaMainLogic logic = Get.put(QaMainLogic());
  final QaMainState state = Get.find<QaMainLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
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
              title: 'Mika默契问答',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
            Stack(
              children: [
                Column(
                  children: [_buildSetQuestion(), _buildTestPaper(context)],
                ),
                Container(
                  width: 40.w,
                  height: 180.h,
                  margin:
                      const EdgeInsets.only(top: 36 + 14, left: 32, right: 32),
                  alignment: Alignment.bottomLeft,
                  child: Image.asset(
                    'assets/images/pz.webp',
                    fit: BoxFit.fill,
                    width: 41.w,
                    height: 36.w,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 出题
  Widget _buildSetQuestion() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 180.h,
          margin: const EdgeInsets.only(top: 36, left: 18, right: 18),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/qa_main_top_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.center,
          child: Column(
            children: [
              SizedBox(
                height: 48.h,
              ),
              Image.asset(
                'assets/images/qa_main_top_img1.png',
                width: 256.w,
                height: 38.h,
                fit: BoxFit.fill,
              ),
              GestureDetector(
                child: Container(
                  width: 112.w,
                  height: 44.h,
                  margin: const EdgeInsets.only(top: 18, left: 115, right: 115),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(23),
                    image: const DecorationImage(
                        image: AssetImage('assets/images/qa_main_btn.png'),
                        fit: BoxFit.contain),
                  ),
                  alignment: Alignment.center,
                ),
                onTap: () {
                  logic.toSetQuestion();
                },
              )
            ],
          ),
        ),
        Container(
            width: double.infinity,
            height: 46.h,
            margin: const EdgeInsets.only(top: 40),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_wc.png'),
                fit: BoxFit.fill,
              ),
            )
        )
      ],
    );
  }

  /// 考试卷
  Widget _buildTestPaper(BuildContext context) {
    return Container(
      height: 462.h,
      margin: const EdgeInsets.only(top: 2, left: 18, right: 18),
      padding: const EdgeInsets.only(top: 50, bottom: 50),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/qa_main_bg1.png'),
          fit: BoxFit.contain,
        ),
      ),
      alignment: Alignment.topCenter,
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        /*child: Obx(() => ListView.builder(
          itemBuilder: (context, index) {
            return _returnItemWidget(index);
          },
          itemCount: state.tacitQuestionsList.value.length,
        )),*/
        child: Obx(() => EasyRefresh(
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
            child: ListView.builder(
              controller: state.listController,
              itemBuilder: (context, index) {
                return _returnItemWidget(index);
              },
              itemCount: state.tacitQuestionsList.value.length,
            )
        )),
      ),
    );
  }

  /// 阅卷完成
  Widget _buildTestPaperItemOne(String score, int index) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 40, right: 24, top: 16),
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 26),
                  padding: const EdgeInsets.only(
                      top: 20, bottom: 20, left: 28, right: 28),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/qa_bg_2.png'),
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
                            state.tacitQuestionsList.value[index].createTime!.substring(0,10),
                            style: TextStyle(
                                fontSize: 12.sp, color: ColorUtil.color_A5908F),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Container(
                            width: 170.w,
                            child: Text(
                              '发起人：${logic.userCenter.user?.other_user?.code == state.tacitQuestionsList.value[index].userCode
                                  ? logic.userCenter.user?.other_user?.name
                                  : logic.userCenter.user?.name}',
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
                              '答卷方：${logic.userCenter.user?.other_user?.code == state.tacitQuestionsList.value[index].userCode
                                  ? logic.userCenter.user?.name
                                  : logic.userCenter.user?.other_user?.name}',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_845D5B,
                                  fontWeight: FontWeight.w700),
                            ),
                          )
                        ],
                      ),
                      _returnScoreNum(score)
                    ],
                  ),
                ),
                Positioned(
                  top: 32,
                  left: 6,
                  child: Image.asset(
                    'assets/images/qa_img_2.png',
                    fit: BoxFit.fill,
                  ),
                ),
                _returnScoreImg(score)
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 16, left: 42, right: 18),
            child: Image.asset(
              'assets/images/my_h.webp',
              width: 285.w,
              height: 1.h,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.qaComplete, parameters: {"id": "${state.tacitQuestionsList[index].id!}"});
      },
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
      right: 22,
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
                margin: const EdgeInsets.only(bottom: 20),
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
                margin: const EdgeInsets.only(bottom: 20),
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
                margin: const EdgeInsets.only(bottom: 20),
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
            margin: const EdgeInsets.only(bottom: 20),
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

  /// 去答题
  Widget _buildAnswerQuestions(int index) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 32, right: 36),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 20, bottom: 20, left: 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.tacitQuestionsList[index].createTime!.substring(0,10),
                        style: TextStyle(
                            fontSize: 12.sp, color: ColorUtil.color_A5908F),
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      Container(
                        width: 145.w,
                        child: Text(
                          '发起人：${logic.userCenter.user?.other_user?.name}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                            fontFamily: 'pingfangFont',),
                        ),
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      Container(
                        width: 145.w,
                        child: Text(
                          '答卷方：${logic.userCenter.user?.name}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                            fontFamily: 'pingfangFont',),
                        ),
                      )
                    ],
                  ),
                  Container(
                    width: 90.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FEDC9A,
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                          image: AssetImage('assets/images/exchange_btn.webp'),
                          centerSlice: Rect.fromLTRB(30, 0, 150, 40),
                          fit: BoxFit.fill),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '去答题',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtil.color_7D565B,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 42, right: 18),
            child: Image.asset(
              'assets/images/my_h.webp',
              width: 285.w,
              height: 1.h,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.qaAnswer, arguments: state.tacitQuestionsList[index]);
      },
    );
  }

  /// 催一催
  Widget _buildUrge(int index) {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 32, right: 36),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 20, bottom: 20, left: 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.tacitQuestionsList[index].createTime!.substring(0,10),
                        style: TextStyle(
                            fontSize: 12.sp, color: ColorUtil.color_A5908F),
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      Container(
                        width: 145.w,
                        child: Text(
                          '发起人：${logic.userCenter.user?.name}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                            fontFamily: 'pingfangFont',),
                        ),
                      ),
                      SizedBox(
                        height: 4.h,
                      ),
                      Container(
                        width: 145.w,
                        child: Text(
                          '答卷方：${logic.userCenter.user?.other_user?.name}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700,
                            fontFamily: 'pingfangFont',),
                        ),
                      )
                    ],
                  ),
                  Container(
                    width: 90.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_F2ECE2,
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                          image: AssetImage('assets/images/exchange_btn.webp'),
                          centerSlice: Rect.fromLTRB(30, 0, 150, 40),
                          fit: BoxFit.fill),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '催一催',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtil.color_7D565B,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 42, right: 18),
            child: Image.asset(
              'assets/images/my_h.webp',
              width: 285.w,
              height: 1.h,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
      onTap: () {
        logic.sendMessage('快来答题！');
      },
    );
  }

  /// 返回对应的Item
  Widget _returnItemWidget(int index){
    Widget itemWidget = Container();
    if(state.tacitQuestionsList[index].status == 1){
      itemWidget = _buildTestPaperItemOne(state.tacitQuestionsList[index].score.toString(), index);
    }else{
      if(logic.userCenter.user?.code == state.tacitQuestionsList[index].userCode){
        itemWidget = _buildUrge(index);
      }else{
        itemWidget = _buildAnswerQuestions(index);
      }
    }
    return itemWidget;
  }
}
