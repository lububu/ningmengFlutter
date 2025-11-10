import 'dart:async';
import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/new_interaction.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/main/main/logic.dart';
import 'package:mika/view/utils/loading_dot.dart';

import '../../constant/ColorUtil.dart';
import '../../core/audio/audio_player_util.dart';
import '../../net/api.dart';
import '../../route/Routes.dart';
import '../../user/user_center.dart';
import '../../utils/utils.dart';
import '../../view/main/main/sign/emotion_view.dart';
import 'animate_text_kit.dart';

typedef OnInteractionDialogCallback = void Function(
    int type, bool realFinished);

Future showInteractionNewDialog() {
  return showDialog(
      context: Get.context!,
      barrierColor: Colors.transparent,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(
              canPop: true,
              child: InteractionNewDialog(
              )),
        );
      });
}

class InteractionNewDialog extends StatefulWidget {

  InteractionNewDialog({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InteractionNewDialogState();
  }
}

class _InteractionNewDialogState extends State<InteractionNewDialog>
    with WidgetsBindingObserver {
  final UserManager userCenter = Get.find<UserManager>();
  final MainPageLogic mainLogic = Get.find<MainPageLogic>();
  final GlobalKey<TypeWriterTextState> _globalKey = GlobalKey();

  // 当前显示的对话内容
  var currentContent = '';

  // 最后一个文字对话是否播放完毕
  var dailyBottomWord = "";

  // 当前层级children（对话）
  Children? defaultChildren;

  // 当前可选的按钮选项
  var currentOptions = <Children>[];

  // 当前文字对话是否播放完毕
  var textFinished = false;

  var bottomWidgetHeight = -200.w;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        currentOptions.clear();
        var children = mainLogic.state.interactionBean.value?.detail?.items?.firstOrNull;
        if (children == null) {
        } else {
          defaultChildren = children;
          updateContent("");
        }
      });

      setState(() {
        bottomWidgetHeight = 0;
      });
      //延迟，以显示假装加载中
      _timer = Timer(const Duration(milliseconds: 1500), () {
        _reportInteractionIm();
        startShow();
      });
    });

    WidgetsBinding.instance.addObserver(this);
  }

  _reportInteractionIm() {
    ssReportSSEEvent("talk_im", parameters: {
      "order": mainLogic.state.interactionBean.value?.getName(),
      "type": mainLogic.state.interactionBean.value?.getTypeName() ?? ""
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint('全局生命周期变化: $state');
    if (state == AppLifecycleState.paused) {
      _stopVideo();
    } else if (state == AppLifecycleState.resumed) {}
  }

  _playVideo() {
    AudioPlayerUtil.play('audio/interaction/interaction.mp3',
        releaseMode: ReleaseMode.loop);
  }

  _stopVideo() {
    AudioPlayerUtil.stopType();
  }

  @override
  void dispose() {
    AudioPlayerUtil.setOnSoundCompleted(null);
    AudioPlayerUtil.stopType();
    _globalKey.currentState?.dispose();
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // 关闭互动
  void _close() {
    _globalKey.currentState?.skipAnimation();
    // _onChildEnd();
  }

  // 跳转情感对话
  void _jumpEmotion() {
    ssReportSSEEvent("talk_emotion_im", parameters: {
      "order": mainLogic.state.interactionBean.value?.getName()
    });
    // 跳转情感对话
    Get.dialog(
      PopScope(
        canPop: false,
        child: EmotionPage(
          isRight: defaultChildren!.isRight!,
          title: defaultChildren?.title ?? "",
          str: defaultChildren?.content ?? "",
          back: () {},
        ),
      ),
      barrierDismissible: true,
      useSafeArea: false,
      transitionDuration: const Duration(milliseconds: 200),
      transitionCurve: Curves.easeIn,
      barrierColor: Get.theme.dialogTheme.backgroundColor,
    ).then((_) {
      _onDetailEnd();
    });
  }

  _onDetailEnd() {
    _onChildEnd();
  }

  void _onClick(Children children, int index) {
    setState(() {
      defaultChildren = children;
    });
    if (children.type == 'riddle') {
      // emoji猜成语
      Get.toNamed(Routes.guessPhrase, preventDuplicates: false)?.then((value) {
        if (null != value) {
          if (value['isCorrect'] == 'correct') {
            _handleAnswer(
              children,
              value['answer'],
              true,
              value['id'],
            );
          } else if (value['isCorrect'] == 'error') {
            _handleAnswer(children, value['answer'], false, value['id']);
          }
        }
      });
    } else if (children.type == 'brain') {
      // 脑力全开
      Get.toNamed(Routes.brainSprintPage, preventDuplicates: false)
          ?.then((value) {
        if (null != value) {
          if (value['isCorrect'] == 'correct') {
            _handleAnswer(
              children,
              value['answer'],
              true,
              value['id'],
            );
          } else if (value['isCorrect'] == 'error') {
            _handleAnswer(children, value['answer'], false, value['id']);
          }
        }
      });
    } else if (children.type == 'stalk') {
      // 梗图挑战
      Get.toNamed(Routes.networkImagesChallengePage, preventDuplicates: false)
          ?.then((value) {
        if (null != value) {
          if (value['isCorrect'] == 'correct') {
            _handleAnswer(
              children,
              value['answer'],
              true,
              value['id'],
            );
          } else if (value['isCorrect'] == 'error') {
            _handleAnswer(children, value['answer'], false, value['id']);
          }
        }
      });
    } else if (children.type == 'meme') {
      // 猫meme小剧场
      Get.toNamed(Routes.memeTheaterPage, preventDuplicates: false)
          ?.then((value) {
        if (null != value) {
          if (value['isCorrect'] == 'correct') {
            _handleAnswer(
              children,
              value['answer'],
              true,
              value['id'],
            );
          } else if (value['isCorrect'] == 'error') {
            _handleAnswer(children, value['answer'], false, value['id']);
          }
        }
      });
    } else if (children.type == 'teaser') {
      // 最强大脑
      Get.toNamed(Routes.turn, preventDuplicates: false)?.then((value) {
        if (null != value) {
          if (value['isCorrect'] == 'correct') {
            _handleAnswer(children, value['answer'], true, value['id']);
          } else if (value['isCorrect'] == 'error') {
            _handleAnswer(children, value['answer'], false, value['id']);
          }
        }
      });
    } else if (children.type == 'pin') {
      // 零花钱
      final fish = mainLogic.state.interactionBean.value?.detail?.fish ?? 0;
      _doHttpPinMoney(fish);
      isSuccess = true;
    } else if (children.type == 'no_pin') {
      // 不给零花钱
      isSuccess = false;
      _onDetailEnd();
    } else if (children.type == 'wash') {
      Get.toNamed(Routes.shower, preventDuplicates: false)?.then((value) {
        if (value != null) {
          isSuccess = true;
          _onDetailEnd();
        }
      });
    } else if (children.type == 'no_wash') {
      isSuccess = false;
      _onDetailEnd();
    } else {
      _onDetailEnd();
    }
  }

  _onChildEnd() {
    _stopVideo();
    final childrens = defaultChildren?.children ?? [];
    if (childrens.isNotEmpty == true) {
      if (childrens.length > 1) {
        setState(() {
          currentOptions = childrens;
        });
      } else {
        final child = childrens.first!;
        setState(() {
          currentOptions.clear();
          defaultChildren = child;
        });

        startShow();
      }
    } else {
      if (mainLogic.state.interactionBean.value?.detail == null) {
        ///日常状态不过期，不需要请求下一个
      } else {
        setState(() {
          currentOptions.clear();
          updateContent("");
        });
        final id = mainLogic.state.interactionBean.value?.itemId;
        final canPause = defaultChildren?.canPause ?? false;
        if (id != null) {
          finishInterAction(id, canPause);
        }
      }
    }
  }

  var isSuccess = false;

  /// 完成互动
  finishInterAction(int id, bool canPause) {
    Api.post((client) {
      return canPause
          ? client.pauseNewInteraction(itemId: id)
          : client.finishNewInteraction(itemId: id, isSuccess: isSuccess);
    }).then((result) async {
      ssReportSSEEvent("talk_suc", parameters: {
        "order": mainLogic.state.interactionBean.value?.getName(),
        "type": mainLogic.state.interactionBean.value?.getTypeName() ?? ""
      });
      mainLogic.state.interactionBean.value = null;
      if (result?.valid() == true) {
        await mainLogic.startSetInteraction(result!);
      }
      await Future.delayed(const Duration(milliseconds: 1000));
      final child =
          mainLogic.state.interactionBean.value?.detail?.items?.firstOrNull;
      if (child != null) {
        _reportInteractionIm();
      }
      setState(() {
        print("互动111 ${jsonEncode(child)}");
        defaultChildren = child;
      });
      await Future.delayed(const Duration(milliseconds: 100));
      print("互动222");
      startShow();
    }).catchError((e) {
      Get.back();
    });
  }

  startShow() async {
    print("互动 startShow ${jsonEncode(defaultChildren)}");
    if (defaultChildren != null) {
      if (defaultChildren?.type == "emotion") {
        _jumpEmotion();
      } else {
        if (currentContent != (defaultChildren!.content ?? "")) {
          setState(() {
            dailyBottomWord = "";
            updateContent(defaultChildren!.content ?? "");
          });
        }
      }
    } else {
      ///只有动画的日常
      setState(() {
        dailyBottomWord = mainLogic.state.interactionBean.value?.animation?.animationContent ?? "";
      });
      updateContent(mainLogic.state.interactionBean.value?.animation?.animationTitle ?? "");
    }
  }

  void updateContent(String newContent) {
    print("更新文案：${newContent}");
    if (newContent.isNotEmpty) {
      if (mounted) {
        _playVideo();
      }
    }
    setState(() => (currentContent = replaceName(newContent)));
  }

  // 重新走互动流程
  // isRight = true 获取答对文案
  // isRight = false 获取答错文案
  void _handleAnswer(
      Children children, String correctAnswer, bool isRight, int? id) {
    print(
        "处理游戏结果:${correctAnswer}  ${isRight}  ${jsonEncode(defaultChildren?.children)}");
    final rightChild = defaultChildren?.children
        ?.firstWhereOrNull((element) => element.isRight == isRight);
    if (rightChild != null) {
      setState(() {
        defaultChildren = rightChild;
        currentOptions.clear();
      });
      startShow();
    }
  }
  bool inRequest = false;
  // 给零花钱
  _doHttpPinMoney(int fish) {
    if (fish <= 0) {
      return;
    }
    if (inRequest) {
      return;
    }
    inRequest = true;
    Api.post((client) {
      return client.pinMoney(fish);
    }).then((v) async {
      inRequest = false;
      mainLogic.notGivePocketMoney = false;
      userCenter.loadFishCount();
      ssReportSSEEvent("resource_change", parameters: {
        "change_reason": "给零花钱",
        "change_name": "小鱼干",
        "change_type": "消耗",
        "change_number": fish,
      });
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_COUNT);
      _onDetailEnd();
    }).catchError((e) {

      inRequest = false;
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _close();
      },
      child: Stack(
        children: [
          Container(
            color: Colors.transparent,
          ),
          Align(
            child: IntrinsicHeight(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedOpacity(
                    opacity: currentContent.isNotEmpty ? 0 : 1,
                    duration: const Duration(milliseconds: 300),
                    child: Stack(
                      children: [
                        Container(
                          width: 170.w,
                          height: 76.w,
                          alignment: Alignment.center,
                          padding: EdgeInsets.only(bottom: 7.w),
                          margin: EdgeInsets.only(bottom: 200.w, top: 11.w),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/interaction_word_bg_small.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: LoadingWaveDots(
                            color: const Color(0xFFFFB586),
                            baseSize: 4.w,
                            space: 6.w,
                            animationDuration:
                                const Duration(milliseconds: 1500),
                          ),
                        ),
                        Image.asset(
                          width: 55.w,
                          height: 35.w,
                          'assets/images/hd_dialog_img2.png',
                        )
                      ],
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: currentContent.isNotEmpty ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Stack(
                      children: [
                        ///上边文字显示部分
                        Container(
                            width: 269.w,
                            height: 100.w,
                            margin: EdgeInsets.only(bottom: 200.w, top: 11.w),
                            padding: EdgeInsets.only(
                                left: 34,
                                right: 34,
                                top: isTextMultiline(currentContent)
                                    ? 10.w
                                    : 20.w,
                                bottom: isTextMultiline(currentContent)
                                    ? 17.w
                                    : 27.w),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/interaction_word_bg_big.png'),
                                fit: BoxFit.fill, // 完全填充
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Container(
                              child: Stack(
                                alignment: Alignment.topLeft,
                                children: [
                                  TypeWriterText(
                                    key: _globalKey,
                                    text: currentContent.characters,
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_845D5B,
                                        fontWeight: FontWeight.w700),
                                    onCompleted: () async {
                                      _stopVideo();
                                      await Future.delayed(
                                          const Duration(milliseconds: 1000));
                                      _onChildEnd();
                                    },
                                  ),
                                ],
                              ),
                            )),
                        Image.asset(
                          width: 55.w,
                          height: 35.w,
                          'assets/images/hd_dialog_img2.png',
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: (mainLogic.state.statusBarHeight.value + 14.w),
            left: 17.w,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                width: 38.w,
                height: 38.w,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(assetPath("back_bg.png")))),
                child: Image.asset(
                    assetPath("back_img.webp"),
                  width: 26.w,
                  height: 26.w,
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            bottom: bottomWidgetHeight,
            width: 375.w,
            child: Column(
              children: [
                Image.asset(
                    width: 375.w,
                    height: 59.w,
                    fit: BoxFit.fill,
                    assetPath("main_interaction_pop_bg.png")),
                Container(
                  alignment: Alignment.center,
                  constraints: BoxConstraints(minHeight: 150.w),
                  padding:
                      EdgeInsets.only(left: 37.w, right: 37.w, bottom: 40.w),
                  color: const Color(0xffFFFBF5),
                  child: Column(
                    spacing: 18.w,
                    children: _buildBtns(),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建按钮
  List<Widget> _buildBtns() {
    List<Widget> btns = [];
    if (dailyBottomWord.isNotEmpty) {
      btns.add(Text(
        dailyBottomWord,
        style: TextStyle(
            color: ColorUtil.color_7C565B,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600),
      ));
    } else if (currentOptions.isEmpty) {
      btns.add(Container(
        width: 301.w,
        height: 54.w,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/button_bg_white.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: LoadingWaveDots(
          color: const Color(0xFFFFB586),
          baseSize: 6.w,
          space: 6.w,
          animationDuration: const Duration(milliseconds: 1500),
        ),
      ));
    } else {
      for (var i = 0; i < currentOptions.length; i++) {
        btns.add(GestureDetector(
          onTap: () {
            _onClick(currentOptions[i], i);
          }.myThrottle(milliseconds: 3000),
          child: Container(
            width: 301.w,
            height: 54.h,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/time_img2.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Text(
              currentOptions[i].content ?? "",
              style: TextStyle(
                  color: ColorUtil.color_7C565B,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ));
      }
    }

    return btns;
  }

  ///判断文本是否多行  这里判断 需要大于两行 才拉伸图片
  bool isTextMultiline(String text) {
    var textStyle = TextStyle(
        color: ColorUtil.color_845D5B,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp);

    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      maxLines: null, // 不限制行数
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 274);

    return textPainter.computeLineMetrics().length > 3;
  }

  /// 根据成长阶段获取对应的图片
  String getGrowthStageImg() {
    var stage = "";
    switch (userCenter.user?.mika?.level) {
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
