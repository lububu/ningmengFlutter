import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/utils/chat_audio_message.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/utils/chat_audio_message_for_rong.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../../widget/common_widget.dart';
import '../utils/chatFactory.dart';
import 'logic.dart';
import 'state.dart';

///@desc 结果详情
///@user zchso
///@date 2025/6/18 13:50
class ActDetailResultPagePage extends StatelessWidget {
  ActDetailResultPagePage({Key? key}) : super(key: key);

  final ActDetailResultPageLogic logic = Get.put(ActDetailResultPageLogic());
  final ActDetailResultPageState state =
      Get.find<ActDetailResultPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Container(
            padding: EdgeInsets.only(top: state.statusBarHeight.value),
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(assetPath("act_result_page_bg.webp")))),
            child: Stack(
              children: [
                Positioned(
                    top: 8.w,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                          width: 154.w,
                          height: 25.w,
                          fit: BoxFit.fill,
                          assetPath("act_and_guess_title_icon.webp")),
                    )),
                Positioned(
                    top: 4.w,
                    left: 12.w,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.w),
                        child: Image.asset(
                            fit: BoxFit.fill,
                            width: 26.w,
                            height: 26.w,
                            assetPath("back_img.webp")),
                      ),
                    )),
                Positioned(
                    left: 16.w,
                    right: 16.w,
                    top: 52.w,
                    child: Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image:
                                  AssetImage(assetPath("qa_bg_3.png")))),
                      height: 103.w,
                      child: Stack(
                        children: [
                          Positioned(
                              left: 32.w,
                              top: 19.w,
                              child: Obx(() => Text(state.dataString.value,
                                  style: TextStyle(
                                    color: ColorUtil.color_999999,
                                    fontSize: 11.sp,
                                  )))),
                          Positioned(
                              left: 32.w,
                              top: 43.w,
                              child:
                                  Obx(() => Text("发起人：${state.actorName.value}",
                                      style: TextStyle(
                                        color: ColorUtil.color_7C565B,
                                        fontSize: 14.sp,
                                      )))),
                          Positioned(
                              left: 32.w,
                              top: 66.w,
                              child: Obx(
                                  () => Text("答卷方：${state.guesserName.value}",
                                      style: TextStyle(
                                        color: ColorUtil.color_7C565B,
                                        fontSize: 14.sp,
                                      )))),
                          Positioned(
                              right: 60.w,
                              bottom: 16.w,
                              child: Obx(() => returnScoreNum(
                                  state.score.value.toString()))),
                          Positioned(
                              right: 0,
                              top: 0,
                              child: Obx(() => Image.asset(
                                  width: 65.w,
                                  height: 50.w,
                                  fit: BoxFit.fill,
                                  returnScoreImgSource(
                                      state.score.value.toString())))),
                        ],
                      ),
                    )),
                Positioned(
                    left: 0,
                    right: 0,
                    top: 107.w,
                    height: 34.w,
                    child: Image.asset(
                        fit: BoxFit.fill,
                        assetPath("act_result_card_1_indicator.webp"))),
                Positioned(
                    left: 17.w,
                    top: 167.w,
                    right: 17.w,
                    bottom: 74.w,
                    child: Container(
                      padding: EdgeInsets.only(
                          top: 23.w, left: 28.w, right: 28.w, bottom: 37.w),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image: AssetImage(
                                  assetPath("act_result_card2_bg.webp")))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => Text(
                                "题目：${state.question.value}",
                                style: TextStyle(
                                    color: ColorUtil.color_7C565B,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700),
                              )),
                          SizedBox(
                            height: 9.w,
                          ),
                          Wrap(
                            children: _buildWrapList(),
                          ),
                          SizedBox(
                            height: 12.w,
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                              alignment: Alignment.topCenter,
                              decoration: BoxDecoration(
                                color: const Color(0xfffafafa),
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: Obx(() => ListView.builder(
                                  controller: logic.scrollController,
                                  shrinkWrap: true,
                                  reverse: true,
                                  padding:
                                      EdgeInsets.only(top: 0.w, bottom: 5.w),
                                  itemCount: state.messages.length,
                                  itemBuilder: (context, index) {
                                    return _createMessage(index);
                                  })),
                            ),
                          )
                        ],
                      ),
                    )),
                Positioned(
                    left: 17.w,
                    top: 160.w,
                    child: Image.asset(
                        width: 39.w,
                        height: 39.w,
                        fit: BoxFit.fill,
                        assetPath("act_result_card_2_indicator.webp"))),
                Positioned(
                    left: 49.w,
                    right: 49.w,
                    bottom: 16.w,
                    child: Image.asset(
                        height: 47.w,
                        fit: BoxFit.fill,
                        assetPath("act_result_bottom_icon.webp"))),
                Positioned(
                    right: 0.w,
                    bottom: 90.w,
                    child: GestureDetector(
                      onTap: () {
                        logic.shareActDetail();
                      },
                      child: Image.asset(
                          height: 62.w,
                          width: 50.w,
                          fit: BoxFit.fill,
                          assetPath("separate_share_img.png")),
                    )),
              ],
            ),
          )),
    );
  }

  Widget? _createMessage(int index) {
    print("创建消息");
    final message = state.messages[index];
    final lastMessage =
        index < (state.messages.length - 1) ? state.messages[index + 1] : null;
    if (message is RCIMIWCustomMessage) {
      final type = message.fields?["type"];
      //这儿语音消息不可点击
      if (type == "RC:HQVCMsg") {
        return ActChatAudioMessageForDetail(message, lastMessage: lastMessage);
      }
    }
    if (message is RCIMIWVoiceMessage) {
      return ActChatAudioMessageForDetailRong(message, lastMessage:lastMessage);
    }
    return ChatFactory.createActMessageWidget(message,
        lastMessage: lastMessage, showReadSataus: false);
  }

  /// 回答列表
  List<Widget> _buildWrapList() {
    List<Widget> wrapList = [];

    wrapList.add(Text(
      state.isActor.value ? "Ta回答：" : "我回答：",
      style: TextStyle(
        fontSize: 16.sp,
        color: ColorUtil.color_7C565B,
        fontWeight: FontWeight.w600,
      ),
    ));

    for (var answer in state.answer) {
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
              (answer != state.question.value)
                  ? 'assets/images/painting_complete_cuo.png'
                  : 'assets/images/painting_complete_dui.png',
              width: 14.w, // 指定宽度
              height: 14.h, // 指定高度
              fit: BoxFit.contain,
            )
          ],
        ),
      ));
    }

    return wrapList;
  }
}

/// 成绩分数
Widget returnScoreNum(String score) {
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
                    returnScoreFractionImg(int.parse(score)),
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
                    returnScoreFractionImg(int.parse(score.substring(0, 1))),
                    fit: BoxFit.fitHeight,
                  ),
                  Image.asset(
                    width: 20.w,
                    height: 60.h,
                    returnScoreFractionImg(int.parse(score.substring(1, 2))),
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
