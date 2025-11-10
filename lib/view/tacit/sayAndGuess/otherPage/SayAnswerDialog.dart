import 'dart:convert';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/debouncer_extension.dart';

import '../../../../bean/tacit_audio_bean.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/utils.dart';

///答题弹窗
class SayAnswerDialog extends StatefulWidget {
  TacitAudioItem detailData;

  SayAnswerDialog(this.detailData, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _ActAnswerDialogState();
  }
}

class _ActAnswerDialogState extends State<SayAnswerDialog>
    with SingleTickerProviderStateMixin {
  String selectImage = "";

  UserManager userManager = Get.find<UserManager>();
  List<String> answerImgs = [];

  late FlutterSoundPlayer _mPlayer;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    setState(() {
      answerImgs = widget.detailData?.question?.answerImgs ?? [];
    });
    _initVoicePlayControl();
    initPlayer();
    WidgetsBinding.instance.addPostFrameCallback((_){
      playMyVoice();
    });
  }

  _initVoicePlayControl() {
    controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.value = 1;
    });
  }

  initPlayer() async {
    _mPlayer = FlutterSoundPlayer();
    await _mPlayer.openPlayer();
  }

  ///播放我的出题
  playMyVoice() async {
    if (!controller.isCompleted) {
      controller.stop();
      controller.value = 1;
      _mPlayer!.stopPlayer();
      return;
    }
    final audioData = widget.detailData.audio;
    if (audioData?.isNotEmpty != true) {
      return;
    }
    controller.repeat();
    if (_mPlayer!.isPlaying) {
      _mPlayer!.stopPlayer();
    }
    final data = base64Decode(audioData!);
    await _mPlayer!.startPlayer(
        fromDataBuffer: data,
        codec: Codec.aacADTS,
        whenFinished: () {
          controller.stop();
          controller.value = 1;
        });
  }

  @override
  void dispose() {
    controller?.dispose();
    _mPlayer.stopPlayer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 375.w,
          height: 524.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              //对方头像
              Positioned(
                  left: 25.w,
                  right: 25.w,
                  top: 89.w,
                  bottom: 50.w,
                  child: Container(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(assetPath("wtd_set_edit_bg.png")),
                            fit: BoxFit.fill)),
                    height: 385.w,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Positioned(
                          left: 38.w,
                          top: 40.w,
                          child: Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 5.w),
                                width: 45.w,
                                height: 45.w,
                                alignment: Alignment.center,
                                padding: EdgeInsets.all(3.w),
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage(
                                            assetPath("home_head_bg.png")))),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(5.w),
                                  child: CachedNetworkImage(
                                    imageUrl: userManager
                                            .rxUser.value?.other_user?.head ??
                                        "",
                                    fit: BoxFit.fill,
                                    errorWidget: (context, error, stackTrace) {
                                      return Image.asset(
                                          fit: BoxFit.fill,
                                          width: 45.w,
                                          height: 45.w,
                                          userManager.rxUser.value
                                                  ?.otherDefaultHead() ??
                                              assetPath("default_head_1.webp"));
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                            top: 39.w,
                            left: 94.w,
                            child: GestureDetector(
                              onTap: () {
                                playMyVoice();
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
                                      controller: controller,
                                      fit: BoxFit.fill,
                                      "assets/lottie/audio_play/data.json"),
                                ),
                              ),
                            )),
                        Positioned(
                            top: 113.w,
                            child: Image.asset(
                                width: 63.w,
                                height: 9.w,
                                fit: BoxFit.fill,
                                assetPath(
                                    "say_and_guess_answer_indicator1.webp"))),
                        Positioned(
                            top: 104.w,
                            child: Text(
                              "谁是Ta?",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  height: 1,
                                  color: const Color(0xFF845D5B),
                                  fontWeight: FontWeight.w700,
                                  fontFamily: FontFamily.jcytFont),
                            )),
                        Positioned(
                            top: 136.w,
                            left: 23.w,
                            right: 23.w,
                            child: GridView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                        mainAxisSpacing: 7.w,
                                        crossAxisSpacing: 7.w,
                                        childAspectRatio: 1.7894,
                                        crossAxisCount: 2),
                                itemCount: min(answerImgs.length, 4),
                                itemBuilder: (context, index) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(10.w),
                                    child: GestureDetector(
                                      onTap: () {
                                        if (selectImage == answerImgs[index]) {
                                          return;
                                        }
                                        setState(() {
                                          selectImage = answerImgs[index];
                                        });
                                      },
                                      child: Stack(children: [
                                        CachedNetworkImage(
                                          imageUrl: answerImgs[index],
                                          fit: BoxFit.fill,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10.w),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFFE3E3E3),
                                                  width: 1.w)),
                                        ),
                                        if (selectImage == answerImgs[index])
                                          Container(
                                              alignment: Alignment.center,
                                              color: const Color(0x75000000),
                                              child: Image.asset(
                                                  width: 35.w,
                                                  height: 35.w,
                                                  fit: BoxFit.fill,
                                                  assetPath(
                                                      "say_and_guess_answer_select.webp")))
                                      ]),
                                    ),
                                  );
                                })),
                        Positioned(
                            bottom: 24.w,
                            child: GestureDetector(
                              onTap: () {
                                if (selectImage.isEmpty) {
                                  return;
                                }
                                Get.back(result: selectImage);
                              }.myThrottle(milliseconds: 1500),
                              child: Container(
                                alignment: Alignment.center,
                                height: 44.w,
                                width: 182.w,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(assetPath(selectImage
                                                .isNotEmpty
                                            ? "act_custom_dialog_confirm_select_bg.webp"
                                            : "act_custom_dialog_confirm_unselect_bg.webp")))),
                                child: Text(
                                  "确认",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: const Color(0xFF7C565B),
                                      fontFamily: FontFamily.jcytFont,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            )),
                      ],
                    ),
                  )),
              Positioned(
                right: 19.w,
                top: 76.w,
                child: Image.asset(
                    width: 59.w,
                    height: 65.w,
                    fit: BoxFit.fill,
                    assetPath("say_and_guess_answer_indicator.webp")),
              ),

              Positioned(
                top: 0,
                child: Image.asset(
                    width: 196.w,
                    height: 80.w,
                    fit: BoxFit.fill,
                    assetPath("say_and_guess_answer_title.webp")),
              ),
              Positioned(
                bottom: 0,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset(
                      width: 35.w,
                      height: 35.w,
                      fit: BoxFit.fill,
                      assetPath("login_dialog_one_close.webp")),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
