import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../core/widget/refresher/header/header_loading.dart';
import '../../../main.dart';
import '../../../route/Routes.dart';
import '../tacit_logic.dart';
import 'draw_logic.dart';
import 'draw_state.dart';

/// 你画我猜布局
class DrawPage extends StatelessWidget {
  DrawPage({Key? key}) : super(key: key);

  final DrawLogic logic = Get.put(DrawLogic());
  final DrawState state = Get.find<DrawLogic>().state;

  @override
  Widget build(BuildContext context) {
    List myLists = [];
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg9.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp151324064.jpg&refer=http%3A%2F%2Fimg9.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=8c56e7b36dbdf8c413ead7973f8ab522",
      "name": "心宽方能事达，心静才能人和",
      "desc": "不惧他人的嘲讽，不惧人性的苍凉，不惧命运的无常，他用脚步丈量广袤的土地，用双手托起生命的光亮。",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg1.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp241945378.jpg&refer=http%3A%2F%2Fimg1.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=3743225355e7b0b1128db64a85b585d7",
      "name": "心宽方能事达，心静才能人和",
      "desc": "不惧他人的嘲讽，不惧人性的苍凉，不惧命运的无常，他用脚步丈量广袤的土地，用双手托起生命的光亮。",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg1.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp159958728.jpg&refer=http%3A%2F%2Fimg1.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=aab5f2636fc27d47089546757f1204e8",
      "name": "心宽方能事达，心静才能人和",
      "desc": "古希腊人那里，良好生活与行动不可分离，良古希腊人那里，良好生活与行动不可分离，良行动不可分离，良好行动不可分离，良好",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg9.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp151324064.jpg&refer=http%3A%2F%2Fimg9.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=8c56e7b36dbdf8c413ead7973f8ab522",
      "name": "心宽方能事达，心静才能人和",
      "desc": "不惧他人的嘲讽，不惧人性的苍凉，不惧命运的无常，他用脚步丈量广袤的土地，用双手托起生命的光亮。",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg1.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp241945378.jpg&refer=http%3A%2F%2Fimg1.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=3743225355e7b0b1128db64a85b585d7",
      "name": "心宽方能事达，心静才能人和",
      "desc": "当生活出现重大磨难，挑战人性的时候，任何举措似乎都无可厚非离，良好古希腊人那里，良好生活与行动不可分离，良行动不可分离，良好",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg1.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp159958728.jpg&refer=http%3A%2F%2Fimg1.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=aab5f2636fc27d47089546757f1204e8",
      "name": "心宽方能事达，心静才能人和",
      "desc": "当生活出现重大磨难，挑战人性的时候，任何举措似乎都无可厚非",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg9.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp151324064.jpg&refer=http%3A%2F%2Fimg9.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=8c56e7b36dbdf8c413ead7973f8ab522",
      "name": "心宽方能事达，心静才能人和",
      "desc": "不惧他人的嘲讽，不惧人性的苍凉，不惧命运的无常，他用脚步丈量广袤的土地，用双手托起生命的光亮。",
    });
    myLists.add({
      "img":
          "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg1.doubanio.com%2Fview%2Frichtext%2Flarge%2Fpublic%2Fp241945378.jpg&refer=http%3A%2F%2Fimg1.doubanio.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1648865031&t=3743225355e7b0b1128db64a85b585d7",
      "name": "心宽方能事达，心静才能人和",
      "desc": "不惧他人的嘲讽，不惧人性的苍凉，不惧命运的无常，他用脚步丈量广袤的土地，用双手托起生命的光亮。",
    });

    return MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: Obx(() => state.pictureBeanList.isNotEmpty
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
                  logic.onPictureRefresh();
                },
                onLoading: () async {
                  logic.onPictureLoad();
                },
                child: ListView.builder(
                    itemCount: state.pictureBeanList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return returnItemWidget(index);
                    }),
              )
            : returnEmptyData()));
  }

  /// 返回对应的Item
  Widget returnItemWidget(int index) {
    Widget itemWidget = Container();
    if (state.pictureBeanList[index].status == 1) {
      itemWidget = buildCompleteItem(
          state.pictureBeanList[index].score.toString(), index);
    } else {
      if (state.pictureBeanList[index].userCode ==
          logic.userCenter.user?.code) {
        itemWidget = buildWaitQuestions(index);
      } else {
        itemWidget = buildAnswerQuestions(index);
      }
    }
    return itemWidget;
  }

  /// 完成回答item
  Widget buildCompleteItem(String score, int index) {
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
                              state.pictureBeanList[index].createTime!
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
                                '发起人1：${logic.getQuestionSetUserName(index)}',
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
                      _returnScoreNum(score),
                    ],
                  ),
                ),
                _returnScoreImg(score)
              ],
            ),
          ),
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.paintingCompletePage,
            parameters: {"id": state.pictureBeanList[index].id.toString()});
      },
    );
  }

  /// 去答题
  Widget buildAnswerQuestions(int index) {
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
                              state.pictureBeanList[index].createTime!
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
                  child: Container(
                    width: 10.w,
                    height: 10.h,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image:
                            AssetImage('assets/images/tacit_menu_red_img.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.whatTheDoodleAnswerPage,
            parameters: {"id": "${state.pictureBeanList[index].id}"});
      },
    );
  }

  /// 催一催
  Widget buildWaitQuestions(int index) {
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
                            state.pictureBeanList[index].createTime!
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
                        'assets/images/tacit_cyc_img.png',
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
      onTap: () {
        logic.sendMessage('快来答题！');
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
