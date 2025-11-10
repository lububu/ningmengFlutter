import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';
import '../bean/message_bean.dart';
import '../bean/tacit_picture_detail_bean.dart';
import '../bean/tacit_picture_hint_bean.dart';
import '../constant/ColorUtil.dart';
import '../constant/copywriting.dart';
import '../core/audio/audio_player_util.dart';
import '../core/widget/typing_text/typing_text.dart';
import '../main.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';

/// 你画我猜提醒弹窗 status 0：官方题 1：自定义题
Future showPaintingHintDialog(int status, bool isFirst, TacitPictureDetailQuestion? bean, Function callback) {
  return showDialog(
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
                      canPop: false, child: PaintingHintDialog(status: status, isFirst: isFirst, bean: bean, backCallback: callback,))
                ],
              ),
            ),
          ),
        );
      });
}

/// 提醒弹窗
class PaintingHintDialog extends StatefulWidget {
  int status;
  TacitPictureDetailQuestion? bean;
  bool isFirst;
  Function backCallback;
  final UserManager userCenter = Get.find<UserManager>();
  PaintingHintDialog({required this.status, required this.bean, required this.isFirst, required this.backCallback, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PaintingHintDialogState();
  }
}

class _PaintingHintDialogState extends State<PaintingHintDialog> {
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

  final content = '此题甚妙，令吾辗转反侧，苦思不得其解...';

  String firstText = "";

  int index = 0;

  bool inBaby = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      inBaby = userCenter.user?.inBaby() == true;
    });
    _isMultiline = _calculateMultiline();
    AudioPlayerUtil.play('audio/interaction/interaction.mp3',
        releaseMode: ReleaseMode.loop);
    index = Random().nextInt(10);
    firstText = CopywritingConstant().messageGuessingGameTipsStrs[index];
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
                            text: widget.status == 1 ? content : widget.isFirst == true ? firstText : widget.bean?.mikaTip ?? '',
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
                          visible: getMikaImg().isNotEmpty,
                          child: Image.asset(
                            getMikaImg(),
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
                      children: isShowClick || textFinished ? widget.status == 1 ? _buildBtnToCustomize() : _buildBtnToOfficial() : [],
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

  /// 构建按钮-自定义
  List<Widget> _buildBtnToCustomize() {
    List<Widget> btns = [];
    for (var i = 0; i < 1; i++) {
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
          child: Text('emm...',
            style: TextStyle(
                color: ColorUtil.color_7C565B,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700),
          ),
        ),
        onTap: () {
          Get.back();
        },
      ));
    }
    return btns;
  }

  /// 构建按钮-官方
  List<Widget> _buildBtnToOfficial() {
    List<Widget> btns = [];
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
        child: Text(CopywritingConstant().messageGuessingGameBtn1Strs[index],
          style: TextStyle(
              color: ColorUtil.color_7C565B,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      onTap: () {
        Get.back();
      },
    ));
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
        child: Text('${CopywritingConstant().messageGuessingGameBtn2Strs[index]}（${globalStoreData.globalConfig.value?.paintingFish ?? 0}小鱼干）',
          style: TextStyle(
              color: ColorUtil.color_7C565B,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      onTap: () {
        Get.back();
        widget.backCallback(1, globalStoreData.globalConfig.value?.paintingFish ?? 0, widget.bean?.mikaTip);
      },
    ));
    return btns;
  }

  /// 判断文字是否大于行
  bool _calculateMultiline() {
    _textPainter
      ..text = TextSpan(
        text: widget.status == 1 ? content : widget.isFirst == true ? firstText : widget.bean?.mikaTip ?? '',
        style: TextStyle(
          fontSize: 16.sp,
        ),
      )
      ..layout(maxWidth: 274.w);
    return _textPainter.computeLineMetrics().length > 3;
  }

  /// 获取mika图片
  String getMikaImg() {
    var img = "";
    if (inBaby) {
      img = 'assets/images/wtd_answer_yr_img.png';
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          img = 'assets/images/wtd_answer_yinr_img.png';
          break;
        case 2:
          img = 'assets/images/wtd_answer_sn_img.png';
          break;
        case 3:
          img = 'assets/images/wtd_answer_qn_img.png';
          break;
      }
    }
    return img;
  }
}
