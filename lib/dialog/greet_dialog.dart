import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/utils.dart';

import '../app.dart';
import '../constant/ColorUtil.dart';
import '../core/audio/audio_player_util.dart';
import '../core/widget/typing_text/typing_text.dart';
import '../event/home_refresh_event.dart';
import '../user/user_center.dart';

/// 问安弹窗
Future showGreetDialog(String qaContent, String type, List<String> btnStrs,
    List<Function> onClickes,
    {String mood = ""}) {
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
                      canPop: false,
                      child: GreetDialog(
                        qaContent: replaceName(qaContent),
                        type: type,
                        btnStrs: btnStrs,
                        onClickes: onClickes,
                        mood: mood,
                      ))
                ],
              ),
            ),
          ),
        );
      });
  return dia;
}

/// 提醒弹窗
class GreetDialog extends StatefulWidget {
  String qaContent;
  String type;
  String mood;
  List<String> btnStrs;
  List<Function> onClickes;
  final UserManager userCenter = Get.find<UserManager>();

  GreetDialog(
      {required this.qaContent,
      required this.type,
      required this.btnStrs,
      required this.onClickes,
      this.mood = "",
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _GreetDialogState();
  }
}

class _GreetDialogState extends State<GreetDialog> {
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

  late StreamSubscription<GreetCloseEvent> subscription;

  @override
  void initState() {
    super.initState();

    subscription = App.eventBus.on<GreetCloseEvent>().listen((event) {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });

    _isMultiline = _calculateMultiline();
    AudioPlayerUtil.play('audio/interaction/interaction.mp3',
        releaseMode: ReleaseMode.loop);
    if (widget.type != "") {
      switch (widget.type) {
        case "anniversary": // 纪念日当天
        case "pre_anniversary": // 提前3天纪念日
          ssReportSSEEvent("remind_im", parameters: {"type": "纪念日"});
          break;
        case "diary": // 日记
          ssReportSSEEvent("remind_im",
              parameters: {"type": "闺蜜日记", "mood_type": widget.mood});
          break;
        case "write_diary": // 写日记
          ssReportSSEEvent("remind_im", parameters: {"type": "日记间隔"});
          break;
        case "question": // Mika问答
          ssReportSSEEvent("remind_im", parameters: {"type": "mika问答间隔"});
          break;
        case "picture": // 相册
          ssReportSSEEvent("remind_im", parameters: {"type": "相册间隔"});
          break;
        case "tacit_question": // 你问我猜间隔
          ssReportSSEEvent("remind_im", parameters: {"type": "你问我猜间隔"});
          break;
        case "tacit_perform": // 你演我猜间隔
          ssReportSSEEvent("remind_im", parameters: {"type": "你演我猜间隔"});
          break;
        case "tacit_pic": // 你画我猜间隔
          ssReportSSEEvent("remind_im", parameters: {"type": "你画我猜间隔"});
          break;
        case "create_tacit_question": // 创建了（出题）你问我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你问我猜出题"});
          break;
        case "create_tacit_pic_question": // 创建了（出题）你画我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你画我猜出题"});
          break;
        case "create_tacit_perform": // 创建了（出题）你演我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你演我猜出题"});
          break;
        case "create_tacit_audio": // 创建了了你说我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你说我猜出题"});
        case "answer_tacit_question": // 回答了你问我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你问我猜答题"});
        case "answer_tacit_perform": // 回答了你演我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你演我猜答题"});
          break;
        case "answer_tacit_audio": // 回答了你说我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你说我猜答题"});
          break;
        case "answer_tacit_pic_question": // 回答了你画我猜
          ssReportSSEEvent("remind_im", parameters: {"type": "你画我猜答题"});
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

  @override
  void dispose() {
    AudioPlayerUtil.stopType();
    subscription.cancel();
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
                            text: widget.qaContent,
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
    if (widget.type == 'write_diary') {
      final moodStrs = ["烦躁", "难过", "平静", "开心", "幸福", "疲倦", "兴奋"];
      final moodImgs = [
        "assets/images/home_riji_img1.png",
        "assets/images/home_riji_img2.png",
        "assets/images/home_riji_img3.png",
        "assets/images/home_riji_img4.png",
        "assets/images/home_riji_img5.png",
        "assets/images/home_riji_img6.png",
        "assets/images/home_riji_img7.png"
      ];
      btns.add(Container(
        width: 344.w,
        height: 152.h,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/greet_write_diary_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 20, left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '今天的心情',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_845D5B),
                  ),
                  GestureDetector(
                    child: Container(
                      color: Colors.transparent,
                      padding: const EdgeInsets.only(right: 20),
                      child: Image.asset(
                        'assets/images/greet_write_diary_close.webp',
                        width: 24.w,
                        height: 24.w,
                      ),
                    ),
                    onTap: () {
                      widget.onClickes[0](widget.btnStrs[0], -1);
                    },
                  )
                ],
              ),
            ),
            SizedBox(height: 25.h), // 减少间隔高度
            Expanded(
              // 关键修改：占据剩余高度
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 6.w),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 0,
                  ),
                  itemCount: moodStrs.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            moodImgs[index],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            moodStrs[index],
                            style: TextStyle(
                                fontSize: 10.sp, // 减小字号
                                color: ColorUtil.color_846065),
                          )
                        ],
                      ),
                      onTap: () {
                        var moodIndex = 0;
                        switch (moodStrs[index]) {
                          case "烦躁":
                            moodIndex = 6;
                            break;
                          case "难过":
                            moodIndex = 5;
                            break;
                          case "平静":
                            moodIndex = 1;
                            break;
                          case "开心":
                            moodIndex = 7;
                            break;
                          case "幸福":
                            moodIndex = 4;
                            break;
                          case "疲倦":
                            moodIndex = 3;
                            break;
                          case "兴奋":
                            moodIndex = 2;
                            break;
                        }
                        widget.onClickes[1](
                            widget.btnStrs[1], moodIndex.toString());
                      },
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ));
    } else {
      for (var i = 0; i < widget.btnStrs.length; i++) {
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
              widget.btnStrs[i],
              style: TextStyle(
                  color: ColorUtil.color_7C565B,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700),
            ),
          ),
          onTap: () {
            widget.onClickes[i](widget.btnStrs[i], -1);
          },
        ));
      }
    }
    return btns;
  }

  /// 判断文字是否大于行
  bool _calculateMultiline() {
    _textPainter
      ..text = TextSpan(
        text: widget.qaContent,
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
}
