import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';
import '../bean/message_bean.dart';
import '../bean/tacit_picture_hint_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/audio/audio_player_util.dart';
import '../core/widget/typing_text/typing_text.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';

/// 你画我猜-互动游戏提醒弹窗（成功提醒后的）
Future showHintTextDialog(String text) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(canPop: true, child:  HintTextDialog(text: text))
                ],
              ),
            ),
          ),
        );
      });
}

/// 提醒弹窗
class HintTextDialog extends StatefulWidget {
  String text;
  final UserManager userCenter = Get.find<UserManager>();

  HintTextDialog({required this.text, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _HintTextDialogState();
  }
}

class _HintTextDialogState extends State<HintTextDialog> {
  // 文字是否播放完毕
  bool textFinished = false;
  final GlobalKey<TypingTextState> typingKey = GlobalKey();

  late final bool _isMultiline;
  final _textPainter = TextPainter(textDirection: TextDirection.ltr);

  @override
  void initState() {
    super.initState();
    _isMultiline = _calculateMultiline();
    AudioPlayerUtil.play('audio/interaction/interaction.mp3',
        releaseMode: ReleaseMode.loop);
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
                            text: widget.text,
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
                  )
                ],
              ),
            ),
            onTap: () {
              if(textFinished){
                Get.back();
              }else{
                typingKey.currentState?.showAllImmediately();
                setState(() {
                  textFinished = true;
                });
              }
            },
          ),
        )
      ],
    );
  }


  /// 判断文字是否大于行
  bool _calculateMultiline() {
    _textPainter
      ..text = TextSpan(
        text: widget.text,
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
