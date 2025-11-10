import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';

import '../bean/message_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/audio/audio_player_util.dart';
import '../core/widget/typing_text/typing_text.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';

/// 互动提醒弹窗
Future showRemindialog(List<MessageItem> items) {
  Future dia = showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(
                      canPop: false, child: RemindDialog(messageItem: items))
                ],
              ),
            ),
          ),
        );
      });
  return dia;
}

/// 提醒弹窗
class RemindDialog extends StatefulWidget {
  List<MessageItem> messageItem;
  final UserManager userCenter = Get.find<UserManager>();

  RemindDialog({required this.messageItem, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _RemindDialogState();
  }
}

class _RemindDialogState extends State<RemindDialog> {
  // 文字是否播放完毕
  bool textFinished = false;

  // 是否显示按钮
  bool isShowClick = false;

  // 点击屏幕的次数
  int clickNum = 0;
  final GlobalKey<TypingTextState> typingKey = GlobalKey();
  final userCenter = Get.find<UserManager>();

  late final bool _isMultiline;
  final _textPainter = TextPainter(textDirection: TextDirection.ltr);

  // 当前展示提醒的下标
  var currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _isMultiline = _calculateMultiline();
    AudioPlayerUtil.play('audio/interaction/interaction.mp3',
        releaseMode: ReleaseMode.loop);
    ssReportEEvent(0);
  }

  @override
  void dispose() {
    AudioPlayerUtil.stopType();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        RepaintBoundary(
          child: GestureDetector(
            child: Container(
              margin: const EdgeInsets.only(top: 30),
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 200.h,
                  ),
                  Stack(
                    children: [
                      GestureDetector(
                        child: Container(
                          width: 342.w,
                          margin: const EdgeInsets.only(top: 16, bottom: 65),
                          padding: EdgeInsets.only(
                              left: 34,
                              right: 34,
                              top: _isMultiline ? 36 : 52,
                              bottom: _isMultiline ? 36 : 42),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/hd_dialog_img1.png'),
                              fit: BoxFit.fill, // 完全填充
                            ),
                          ),
                          alignment: Alignment.center,
                          child: TypingText(
                            key: typingKey,
                            text:
                                widget.messageItem[currentIndex].content ?? "",
                            interval: 100,
                            onCompleted: () {
                              setState(() {
                                textFinished = true;
                              });
                              AudioPlayerUtil.stopType();
                            },
                            onClickCompleted: () {
                              AudioPlayerUtil.stopType();
                            },
                            style: TextStyle(
                                color: ColorUtil.color_845D5B,
                                fontWeight: FontWeight.w700,
                                fontSize: _isMultiline ? 12.sp : 16.sp),
                          ),
                        ),
                        onTap: () {
                          typingKey.currentState?.showAllImmediately();
                          setState(() {
                            clickNum += 1;
                          });
                          if (clickNum > 1) {
                            setState(() {
                              isShowClick = true;
                            });
                          }
                        },
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 30),
                        child: Image.asset(
                          'assets/images/hd_dialog_img2.png',
                        ),
                      ),
                      Positioned(
                        right: 20,
                        bottom: 0,
                        child: Visibility(
                          visible: getGrowthStageImg().isNotEmpty,
                          child: Image.asset(
                            getGrowthStageImg(),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 82.h,
                  ),
                  SizedBox(
                    height: 216.h,
                    child: Column(
                      children: isShowClick || textFinished ? _buildBtns() : [],
                    ),
                  )
                ],
              ),
            ),
            onTap: () {
              typingKey.currentState?.showAllImmediately();
              setState(() {
                clickNum += 1;
              });
              if (clickNum > 1) {
                setState(() {
                  isShowClick = true;
                });
              }
            },
          ),
        )
      ],
    );
  }

  /// 构建按钮
  List<Widget> _buildBtns() {
    List<Widget> btns = [];
    for (var i = 0; i < 2; i++) {
      btns.add(GestureDetector(
        child: Container(
          width: 276.w,
          height: 54.h,
          margin: const EdgeInsets.only(bottom: 18),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/time_img2.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Text(
            i == 0
                ? widget.messageItem[currentIndex].skipTitle ?? ""
                : widget.messageItem[currentIndex].goTitle ?? "",
            style: TextStyle(
                color: ColorUtil.color_7C565B,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700),
          ),
        ),
        onTap: () {
          if (i == 0) {
            switch (widget.messageItem[currentIndex].type) {
              case "anniversary": // 纪念日当天
              case "pre_anniversary": // 提前3天纪念日
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "纪念日", "choose": "不去"});
                break;
              case "diary": // 日记
                ssReportSSEEvent("remind_suc", parameters: {
                  "type": "闺蜜日记",
                  "mood_type": widget.messageItem[currentIndex].mood ?? "",
                  "choose": "不去"
                });
                break;
              case "write_diary": // 写日记
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "间隔日记提醒", "choose": "不去"});
                break;
              case "question": // 问答
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问答", "choose": "不去"});
                break;
              case "picture": // 相册
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "相册", "choose": "不去"});
                break;
              case "tacit_question": // Mika你问我猜
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "间隔默契问答提醒", "choose": "不去"});
                break;
              case "tacit_pic": // Mika你画我猜

                break;
              case "tacit_perform": // Mika你演我猜

                break;
              case "create_tacit_question" ||
                    "create_tacit_pic_question" ||
                    "create_tacit_perform": // 创建了（出题）你问我猜、创建了你画我猜、创建了你演我猜

                break;
              case "answer_tacit_perform": // 回答了你演我猜

                break;
              case "answer_tacit_pic_question": // 回答了你画我猜

                break;
              case "answer_tacit_question": // 回答了你问我猜
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "默契问答", "choose": "不去"});
                break;
            }
            nextRemind();
          } else {
            switch (widget.messageItem[currentIndex].type) {
              case "anniversary": // 纪念日当天
              case "pre_anniversary": // 提前3天纪念日
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "纪念日", "choose": "去"});
                // 跳转哔哔
                Get.toNamed(Routes.contact)?.then((value) {
                  nextRemind();
                });
                break;
              case "diary": // 日记
                ssReportSSEEvent("remind_suc", parameters: {
                  "type": "闺蜜日记",
                  "mood_type": widget.messageItem[currentIndex].mood ?? "",
                  "choose": "去"
                });
                // 跳转日记详情
                Get.toNamed(Routes.detailsDiary)?.then((value) {
                  nextRemind();
                });
                break;
              case "write_diary": // 写日记
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "间隔日记提醒", "choose": "去"});
                // 跳转创建日记
                Get.toNamed(Routes.createDiary)?.then((value) {
                  nextRemind();
                });
                break;
              case "question": // 问答
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问答", "choose": "去"});
                // 跳转mika问答一级页面
                Api.post((client) {
                  return client.getListQuestions(1, 10);
                }).then((result) async {
                  final questionsList = result?.questions ?? [];
                  if (questionsList.isNotEmpty) {
                    Get.toNamed(Routes.dayQaMainHave)?.then((value) {
                      nextRemind();
                    });
                  } else {
                    Get.toNamed(Routes.dayQaMainNot)?.then((value) {
                      nextRemind();
                    });
                  }
                }).catchError((e) {
                  if (e is RequestFailException) {
                    MyToastUtil.showFormalToast(e.msg);
                  } else {
                    MyToastUtil.showFormalToast('网络请求出错辣~');
                  }
                });
                break;
              case "picture": // 相册
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "相册", "choose": "去"});
                // 跳转相册一级页面
                Get.toNamed(Routes.dripMain)?.then((value) {
                  nextRemind();
                });
                break;
              case "tacit_question": // 默契问答
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "间隔默契问答提醒", "choose": "去"});
                // 跳转默契问答出题页
                // Get.toNamed(Routes.qaSetQuestion)?.then((value){nextRemind();});
                Get.toNamed(Routes.tacitPage)?.then((value) {
                  nextRemind();
                });
                break;
              case "tacit_pic": // Mika你画我猜
                Get.toNamed(Routes.tacitPage)?.then((value) {
                  nextRemind();
                });
                break;
              case "tacit_perform": // Mika你演我猜
                Get.toNamed(Routes.tacitPage)?.then((value) {
                  nextRemind();
                });
                break;
              case "create_tacit_question" ||
                    "create_tacit_pic_question" ||
                    "create_tacit_perform" ||
                    "create_tacit_audio": // 创建了（出题）你问我猜、创建了你画我猜、创建了你演我猜、创建了你说我猜
                // 跳转默契一级页面
                Get.toNamed(Routes.tacitPage)?.then((value) {
                  nextRemind();
                });
                break;
              case "answer_tacit_perform": // 回答了你演我猜
                final id = widget.messageItem[currentIndex].dataId;
                if (id == null) {
                  return;
                }
                Api.post((client) {
                  return client.tacitPerformDetail(id);
                }).then((result) async {
                  if (result != null) {
                    if (result.status == 0) {
                      Get.toNamed(
                        Routes.actAndGuess,
                        arguments: result,
                      )?.then((value) {
                        nextRemind();
                      });
                    } else if (result.status == 1) {
                      Get.toNamed(Routes.actAndGuessDetailResult, arguments: id)
                          ?.then((value) {
                        nextRemind();
                      });
                    }
                  }
                }).catchError((e) {
                  if (e is RequestFailException) {
                    MyToastUtil.showFormalToast(e.msg);
                  } else {
                    MyToastUtil.showFormalToast('网络请求出错辣~');
                  }
                });
                break;
              case "answer_tacit_audio": // 回答了你说我猜
                final id = widget.messageItem[currentIndex].dataId;
                if (id == null) {
                  return;
                }
                Api.post((client) {
                  return client.tacitAudioDetail(id);
                }).then((result) async {
                  if (result != null) {
                    if (result.status == 0) {
                      Get.toNamed(
                        Routes.sayAndGuessPage,
                        arguments: result,
                      )?.then((value) {
                        nextRemind();
                      });
                    } else if (result.status == 1) {
                      Get.toNamed(Routes.sayAndGuessDetailResult, arguments: id)
                          ?.then((value) {
                        nextRemind();
                      });
                    }
                  }
                }).catchError((e) {
                  if (e is RequestFailException) {
                    MyToastUtil.showFormalToast(e.msg);
                  } else {
                    MyToastUtil.showFormalToast('网络请求出错辣~');
                  }
                });
                break;
              case "answer_tacit_pic_question": // 回答了你画我猜
                // 跳转你画我猜阅卷完成页
                Get.toNamed(Routes.paintingCompletePage, parameters: {
                  "id": "${widget.messageItem[currentIndex].dataId}"
                })?.then((value) {
                  nextRemind();
                });
                break;
              case "answer_tacit_question": // 回答了你问我猜
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "默契问答", "choose": "去"});
                // 跳转该Mika默契问答的阅卷完成页
                Get.toNamed(Routes.qaComplete, parameters: {
                  "id": "${widget.messageItem[currentIndex].dataId}"
                })?.then((value) {
                  nextRemind();
                });
                break;
            }
          }
        },
      ));
    }
    return btns;
  }

  /// 判断文字是否大于行
  bool _calculateMultiline() {
    _textPainter
      ..text = TextSpan(
        text: widget.messageItem[currentIndex].content,
        style: TextStyle(
          fontSize: 16.sp,
        ),
      )
      ..layout(maxWidth: 274.w);
    return _textPainter.computeLineMetrics().length > 3;
  }

  /// 根据成长阶段获取对应的图片
  String getGrowthStageImg() {
    var stage = "";
    switch (widget.userCenter.user?.mika?.level) {
      case 0 || 1:
        stage = "assets/images/mika_growth_stage_img1.png";
        break;
      case 2:
        stage = "assets/images/mika_growth_stage_img2.png";
        break;
      case 3:
        stage = "assets/images/mika_growth_stage_img3.png";
        break;
      case 4:
        stage = "assets/images/mika_growth_stage_img4.png";
        break;
    }
    return stage;
  }

  /// 下一条提醒
  void nextRemind() {
    if (widget.messageItem.length > 1) {
      if (currentIndex < widget.messageItem.length - 1) {
        setState(() {
          currentIndex++;
        });
        ssReportEEvent(currentIndex);
      } else {
        Get.back();
      }
    } else {
      Get.back();
    }
  }

  /// 根据type埋点，每次展示时用
  void ssReportEEvent(int index) {
    if (widget.messageItem[index].type != "") {
      switch (widget.messageItem[index].type) {
        case "anniversary": // 纪念日当天
        case "pre_anniversary": // 提前3天纪念日
          ssReportSSEEvent("remind_im", parameters: {"type": "纪念日"});
          break;
        case "diary": // 日记
          ssReportSSEEvent("remind_im", parameters: {
            "type": "闺蜜日记",
            "mood_type": widget.messageItem[currentIndex].mood ?? ""
          });
          break;
        case "write_diary": // 写日记
          ssReportSSEEvent("remind_im", parameters: {"type": "间隔日记提醒"});
          break;
        case "answer_tacit_question": // 回答了你问我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "默契问答"});
          break;
        case "question": // 问答
          ssReportSSEEvent("remind_im", parameters: {"type": "问答"});
          break;
        case "picture": // 相册
          ssReportSSEEvent("remind_im", parameters: {"type": "相册"});
          break;
        case "tacit_question": // 默契问答
          ssReportSSEEvent("remind_im", parameters: {"type": "间隔默契问答提醒"});
          break;
        case "早上": // 问安早上
          ssReportSSEEvent("remind_im",
              parameters: {"type": "问安", "say_hello_type": "早上"});
          break;
        case "中午": // 问安中午
          ssReportSSEEvent("remind_im",
              parameters: {"type": "问安", "say_hello_type": "中午"});
          break;
        case "下午": // 问安下午
          ssReportSSEEvent("remind_im",
              parameters: {"type": "问安", "say_hello_type": "下午"});
          break;
        case "晚上": // 问安晚上
          ssReportSSEEvent("remind_im",
              parameters: {"type": "问安", "say_hello_type": "晚上"});
          break;
      }
    }
  }
}
