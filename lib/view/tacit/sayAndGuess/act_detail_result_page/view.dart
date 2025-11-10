import 'dart:convert';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/utils/chat_audio_message.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/utils/chat_audio_message_for_rong.dart';
import 'package:mika/view/tacit/actAndGuess/utils/chatFactory.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../../../utils/dash_decoration.dart';
import '../../widget/common_widget.dart';
import 'logic.dart';
import 'state.dart';

///@desc 结果详情
///@user zchso
///@date 2025/6/18 13:50
class SayAndGuessDetailResultPagePage extends StatelessWidget {
  SayAndGuessDetailResultPagePage({Key? key}) : super(key: key);

  final SayAndGuessDetailResultPageLogic logic =
      Get.put(SayAndGuessDetailResultPageLogic());
  final SayAndGuessDetailResultPageState state =
      Get.find<SayAndGuessDetailResultPageLogic>().state;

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
                    top: 14.w,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                          width: 154.w,
                          height: 25.w,
                          fit: BoxFit.fill,
                          assetPath("say_and_guess_title_icon.webp")),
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
                              image: AssetImage(assetPath("qa_bg_3.png")))),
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
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "题目：",
                              style: TextStyle(
                                  color: ColorUtil.color_7C565B,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700),
                            ),
                            SizedBox(
                              height: 9.w,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              spacing: 8.w,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      width: 35.w,
                                      height: 35.w,
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.all(3.w),
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                              fit: BoxFit.fill,
                                              image: AssetImage(assetPath(
                                                  "home_head_bg.png")))),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(5.w),
                                        child: CachedNetworkImage(
                                          imageUrl: state.actorHead.value ?? "",
                                          fit: BoxFit.fill,
                                          errorWidget:
                                              (context, error, stackTrace) {
                                            return Image.asset(
                                                fit: BoxFit.fill,
                                                width: 35.w,
                                                height: 35.w,
                                                assetPath(
                                                    "default_head_1.webp"));
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                    child: GestureDetector(
                                  onTap: () {
                                    logic.playMyVoice();
                                  },
                                  child: Container(
                                    width: 107.w,
                                    height: 46.w,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            fit: BoxFit.fill,
                                            image: AssetImage(assetPath(
                                                "chat_for_guess_right.webp")))),
                                    child: Transform(
                                      transform: Matrix4.identity()
                                        ..translate(20.w)
                                        ..rotateY(pi),
                                      child: LottieBuilder.asset(
                                          width: 20.w,
                                          height: 20.w,
                                          repeat: true,
                                          controller: logic.controller,
                                          fit: BoxFit.fill,
                                          "assets/lottie/audio_play/data.json"),
                                    ),
                                  ),
                                )),
                              ],
                            ),
                            SizedBox(
                              height: 28.w,
                            ),
                            Column(
                              spacing: 10.w,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _buildWrapList(),
                            ),
                            SizedBox(
                              height: 12.w,
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                              alignment: Alignment.topCenter,
                              decoration: BoxDecoration(
                                color: const Color(0xfffafafa),
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: Obx(() {
                                print("更新列表:${state.messages.length}");
                                return ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    reverse: true,
                                    padding:
                                        EdgeInsets.only(top: 0.w, bottom: 5.w),
                                    itemCount: state.messages.length,
                                    itemBuilder: (context, index) {
                                      return _createMessage(index);
                                    });
                              }),
                            )
                          ],
                        ),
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
              ],
            ),
          )),
    );
  }

  Widget _createMessage(int index) {
    final message = state.messages[index];

    print("创建消息:${jsonEncode(message)}");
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
      return ActChatAudioMessageForDetailRong(message,
          lastMessage: lastMessage);
    }
    final holder = ChatFactory.createActMessageWidget(message,
        lastMessage: lastMessage, showReadSataus: false);
    return holder;
  }

  /// 回答列表
  List<Widget> _buildWrapList() {
    List<Widget> wrapList = [];

    wrapList.add(Text(
      "Ta选择:",
      style: TextStyle(
          fontSize: 16.sp,
          color: ColorUtil.color_845D5B,
          fontWeight: FontWeight.w700,
          fontFamily: FontFamily.jcytFont),
    ));

    for (var answer in state.answer) {
      final isCorrect = answer == state.resultSImg.value;
      wrapList.add(Container(
          height: 118.w,
          width: 151.w,
          alignment: Alignment.center,
          decoration: DashDecoration(
            color: Colors.white,
            radius: Radius.circular(16.w),
            lineColor:
                isCorrect ? const Color(0xffb6e774) : const Color(0xfff45c50),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 16.w,
                top: 13.w,
                child: Text(
                  "Ta选择",
                  style: TextStyle(
                      fontSize: 13.sp,
                      height: 1,
                      color: const Color(0xff845D5B)),
                ),
              ),
              Positioned(
                  right: 27.w,
                  top: 9.w,
                  child: Image.asset(
                      width: 17.w,
                      height: 17.w,
                      fit: BoxFit.fill,
                      assetPath(isCorrect
                          ? "act_answer_correct.webp"
                          : "act_answer_wrong.webp"))),
              Positioned(
                  left: 11.w,
                  right: 11.w,
                  top: 34.w,
                  bottom: 11.w,
                  child: Stack(
                    children: [
                      isCorrect
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(10.w),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  if (state.videoPlayerController.value != null)
                                    VlcPlayer(

                                      controller:
                                          state.videoPlayerController.value!,
                                      aspectRatio: 16 / 9,
                                      placeholder: Container(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius:
                                            BorderRadius.circular(10.w),
                                        border: Border.all(
                                            color: const Color(0xFFE3e3e3),
                                            width: 1.w)),
                                  ),
                                  if (!state.videoIsPlay.value)
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () async {
                                        logic.playVideo();
                                      },
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            color: const Color(0x33000000),
                                          ),
                                          Image.asset(
                                              width: 32.w,
                                              height: 31.w,
                                              fit: BoxFit.fill,
                                              assetPath(
                                                  "say_and_guess_play_icon.webp"))
                                        ],
                                      ),
                                      // child: Image.asset(
                                      //     width: 32.w,
                                      //     height: 31.w,
                                      //     fit: BoxFit.fill,
                                      //     assetPath(
                                      //         "say_and_guess_play_icon.webp")),
                                    ),
                                ],
                              ),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(10.w),
                                  border: Border.all(
                                      color: const Color(0xFFE3e3e3),
                                      width: 1.w)),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(9.w),
                                child: CachedNetworkImage(
                                  imageUrl: answer,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                    ],
                  ))
            ],
          )));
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
