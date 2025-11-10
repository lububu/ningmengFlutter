import 'dart:convert';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/main.dart';
import 'package:mika/view/utils/animation_widget.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:mika/view/witch_poison/chatItem/chat_audio_message.dart';
import 'package:mika/view/witch_poison/chatItem/chat_emoji_message.dart';
import 'package:mika/view/witch_poison/chatItem/chat_text_message.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
import 'package:vibration/vibration.dart';

import '../../user/user_center.dart';
import '../../utils/text_input_limit.dart';
import '../../utils/utils.dart';
import '../contact/data/chat_items/message_type.dart';
import '../widgets/audio_record.dart';
import 'logic.dart';
import 'state.dart';

///@desc 女巫毒药
///@user zchso
///@date 2025/7/9 15:03
class WitchPoisonPage extends StatelessWidget {
  WitchPoisonPage({Key? key}) : super(key: key);

  final WitchPoisonLogic logic = Get.put(WitchPoisonLogic());
  final WitchPoisonState state = Get.find<WitchPoisonLogic>().state;
  final userManager = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          print("跳出：${didPop}");
          if (!didPop) {
            logic.stopGame();
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: const Color(0xff776184),
          body: Stack(
            children: [
              buildGamePage(context),
              buildWait(),
              _buildToolBar(context),
              Obx(() {
                return state.showAudioRecord.value
                    ? AudioRecordWidget(
                        logic: logic.audioRecordLogic,
                      )
                    : const SizedBox();
              }),
            ],
          ),
        ));
  }

  ///创建游戏界面
  buildGamePage(BuildContext context) {
    return Stack(
      children: [
        Positioned(
            top: 0,
            child: Image.asset(
                width: 375.w,
                height: 304.w,
                fit: BoxFit.fill,
                assetPath("poison_top_bg.webp"))),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            logic.closeInput();
          },
          child: Container(
            color: Colors.transparent,
          ),
        ),
        Positioned(
            top: 127.w,
            left: 92.w,
            child: Image.asset(
                width: 196.w,
                height: 78.w,
                fit: BoxFit.fill,
                assetPath("poison_top_status_bg.webp"))),

        Positioned(
            top: 105.w,
            left: 156.w,
            child: Obx(() => LottieBuilder.asset(
                  state.eyeAnimation.value,
                  width: 63.w,
                  height: 38.w,
                  repeat: state.eyeRepeat.value,
                  fit: BoxFit.fill,
                ))),

        ///对方头像
        Positioned(
            top: 137.w,
            left: 32.w,
            width: 63.w,
            height: 63.w,
            child: Stack(
              children: [
                Positioned(
                  left: 7.w,
                  right: 7.w,
                  top: 7.w,
                  bottom: 7.w,
                  child: CachedNetworkImage(
                    imageUrl: userManager.user?.other_user?.head ?? "",
                    fit: BoxFit.fill,
                    errorWidget: (context, error, stackTrace) {
                      return Image.asset(
                          fit: BoxFit.fill,
                          width: 50.w,
                          height: 50.w,
                          userManager.user?.otherDefaultHead() ?? "");
                    },
                  ),
                ),
                Image.asset(
                  assetPath("poison_head_border.webp"),
                  width: 63.w,
                  height: 63.w,
                  fit: BoxFit.fill,
                ),
              ],
            )),

        ///对方vip标识
        if (globalStoreData.mProperty.value?.isOtherVip() == true)
          Positioned(
              top: 130.w,
              left: 27.w,
              child: Image.asset(
                  width: 25.w,
                  height: 25.w,
                  fit: BoxFit.fill,
                  assetPath("vip_indicator.webp"))),
        ///我的头像
        Positioned(
            top: 137.w,
            right: 32.w,
            width: 63.w,
            height: 63.w,
            child: Stack(
              children: [
                Positioned(
                  left: 7.w,
                  right: 7.w,
                  top: 7.w,
                  bottom: 7.w,
                  child: CachedNetworkImage(
                    imageUrl: userManager.user?.head ?? "",
                    fit: BoxFit.fill,
                    errorWidget: (context, error, stackTrace) {
                      return Image.asset(
                          fit: BoxFit.fill,
                          width: 50.w,
                          height: 50.w,
                          userManager.user?.defaultHead() ?? "");
                    },
                  ),
                ),
                Transform(
                  transform: Matrix4.rotationY(2 * pi),
                  child: Image.asset(
                    assetPath("poison_head_border.webp"),
                    width: 63.w,
                    height: 63.w,
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            )),

        ///我的vip标识
        if (globalStoreData.mProperty.value?.isVip() == true)
          Positioned(
              top: 132.w,
              right: 74.w,
              child: Image.asset(
                  width: 25.w,
                  height: 25.w,
                  fit: BoxFit.fill,
                  assetPath("vip_indicator.webp"))),
        Positioned(
            top: 147.w,
            right: 121.w,
            left: 121.w,
            child: Obx(() => Container(
                  alignment: Alignment.center,
                  height: 27.w,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(assetPath(state.word1Bg.value)))),
                  child: Obx(() => Text(state.word1.value,
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xff2A1B36),
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700))),
                ))),
        Positioned(
            top: 179.w,
            right: 92.w,
            child: Container(
              width: 196.w,
              alignment: Alignment.center,
              child: Obx(() => Text(state.word2.value,
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700))),
            )),

        ///食物列表
        Positioned(
            top: 217.w,
            left: 30.w,
            right: 30.w,
            child: Container(
              child: GridView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 12,
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 0,
                    childAspectRatio: 1,
                    crossAxisSpacing: 4.w,
                  ),
                  itemBuilder: (context, index) {
                    return Obx(() => _buildFoodItem(index));
                  }),
            )),

        ///聊天
        Positioned(
            left: 15.w,
            right: 15.w,
            bottom: 50.w,
            top: 435.w,
            child: Container(
              padding: EdgeInsets.only(
                  bottom: 50.w, left: 12.w, right: 12.w, top: 20.w),
              decoration: BoxDecoration(
                  color: const Color(0xff857291),
                  border:
                      Border.all(width: 2.w, color: const Color(0x1c48384a)),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.w),
                      topRight: Radius.circular(30.w))),
              child: _createMessageContent(),
            )),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInputArea(context),
              Obx(() => Container(
                    child: state.showEmojiPicker.value
                        ? _buildEmojiPicker()
                        : null,
                  )),
            ],
          ),
        )
      ],
    );
  }

  _buildFoodItem(int index) {
    print("刷新item：${index}");
    final isSelect = state.foodSelectIndex.contains(index);
    if (isSelect) {
      return const SizedBox();
    }

    final isMyPoison = state.meSelectPoison.value == index;
    final id = (state.foodImages.length > index) ? state.foodImages[index] : 1;
    final foodImg = "poison_food_${id}.webp";
    return FoodWidget(
        isAnimating: (state.animationIndex.value == index),
        isMyPoison: isMyPoison,
        foodImg: foodImg,
        onTab: () {
          if (fastClick()) {
            return;
          }
          logic.selectFood(index);
        });
  }

//  输入内容部分
  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: 15.w,
          top: 16.w,
          right: 15.w,
          bottom: 20.w + MediaQuery.of(context).viewInsets.bottom),
      decoration: BoxDecoration(
        color: const Color(0xff423345),
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            spreadRadius: 1,
            offset: const Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        spacing: 8.w,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: Container(
            padding: EdgeInsets.all(7.w),
            constraints: BoxConstraints(minHeight: 41.w),
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    centerSlice: const Rect.fromLTRB(60, 10, 200, 30),
                    image: AssetImage(
                      assetPath("chat_input_bg.png"),
                    ))),
            child: Row(
              spacing: 8.w,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    state.inputTypeKeyboard.value =
                        !state.inputTypeKeyboard.value;
                    if (!state.inputTypeKeyboard.value) {
                      state.showEmojiPicker.value = false;
                    }
                  },
                  child: Obx(() => state.inputTypeKeyboard.value
                      ? Image.asset(
                          width: 28.w,
                          height: 28.w,
                          assetPath("input_type_mic.webp"))
                      : Image.asset(
                          width: 28.w,
                          height: 28.w,
                          assetPath("input_type_keyboard.webp"))),
                ),
                Expanded(
                  child: Obx(() => state.inputTypeKeyboard.value
                      ? Container(
                          // constraints: BoxConstraints(maxHeight: 28.w),
                          alignment: Alignment.center,
                          child: TextField(
                            textAlignVertical: TextAlignVertical.top,
                            controller: logic.textController,
                            focusNode: logic.focusNode,
                            maxLength: 300,
                            cursorWidth: 2,
                            textAlign: TextAlign.start,
                            cursorHeight: 18,
                            cursorRadius: const Radius.circular(1),
                            cursorColor: const Color(0xFF7B6283),
                            inputFormatters: [LengthFormatter(300)],
                            decoration: const InputDecoration(
                              hintText: '点击输入你的想法',
                              counterText: "",
                              hintStyle: TextStyle(color: Color(0xFFC4ACAD)),
                              border: OutlineInputBorder(),
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 4),
                            ),
                            maxLines: 5,
                            minLines: 1,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6C6058),
                            ),
                            onSubmitted: logic.handleSendMessage,
                          ),
                        )
                      : GestureDetector(
                          onPanDown: (_) {
                            logic.startAudioRecord();
                          },
                          onPanUpdate: (detail) async {
                            final cancel = detail.localPosition.dy < -100;
                            if (cancel !=
                                logic.audioRecordLogic.cancelAction.value) {
                              logic.audioRecordLogic.cancelAction.value =
                                  cancel;
                              if (await Vibration.hasVibrator() == true) {
                                Vibration.vibrate(duration: 50);
                              }
                            }
                          },
                          onPanEnd: (_) {
                            logic.stopAudioRecord();
                          },
                          onPanCancel: () {},
                          child: Container(
                            height: 28.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: const Color(0xFFF2ECE2),
                                borderRadius: BorderRadius.circular(16)),
                            child: const Text(
                              "按住说话",
                              style: TextStyle(
                                  fontSize: 14, color: Color(0xFF6C6058)),
                            ),
                          ),
                        )),
                ),
                GestureDetector(
                  onTap: logic.toggleEmojiPicker,
                  child: Obx(() => Image(
                        image: AssetImage(
                          state.showEmojiPicker.value
                              ? 'assets/images/chat_keyboard_img.png'
                              : 'assets/images/chat_icon_img.png',
                        ),
                        // onPressed: contactLogic.toggleEmojiPicker,
                      )),
                ),
              ],
            ),
          )),
          GestureDetector(
            onTap: () => logic.handleSendMessage(logic.textController.text),
            child: Obx(() => Image.asset(
                  width: 68.w,
                  height: 41.w,
                  fit: BoxFit.fill,
                  state.canSend.value
                      ? 'assets/images/mine_feedback_send_btn_yes_img.png'
                      : "assets/images/mine_feedback_send_btn_not_img.png",
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiPicker() {
    return Container(
      height: 300.w,
      color: const Color(0xff423345),
      child: GridView.builder(
        padding: const EdgeInsets.only(left: 18, right: 18, bottom: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: state.emojis.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => logic.addEmoji(state.emojis[index]),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                state.emojis[index]["image"],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _createMessageContent() {
    return GestureDetector(
      onTap: () => logic.hideKeyboard(),
      child: Container(
        color: Colors.transparent,
        child: Obx(
          () => state.messages.isNotEmpty
              ? Container(
                  alignment: Alignment.topCenter,
                  child: ListView.builder(
                      shrinkWrap: true,
                      reverse: true,
                      padding: EdgeInsets.zero,
                      controller: logic.scrollController,
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        return createActMessageWidget(state.messages[index]);
                      }),
                )
              : _buildEmptyState(),
        ),
      ),
    );
  }

  Widget? createActMessageWidget(RCIMIWMessage message) {
    print("创建消息:${jsonEncode(message)}");
    switch (message.messageType) {
      case RCIMIWMessageType.text:
        {
          return ChatTextMessage(message as RCIMIWTextMessage);
        }
      case RCIMIWMessageType.voice:
        return ChatAudioMessage(message as RCIMIWVoiceMessage);
      case RCIMIWMessageType.custom:
        {
          final customMessage = message as RCIMIWCustomMessage;
          if (message.identifier == EMOJI_MESSAGE) {
            return ChatEmojiMessage(customMessage);
          }
        }
      default:
        {
          return const SizedBox();
        }
    }
  }

  _buildEmptyState() {
    return SizedBox();
  }

  ///等待界面
  buildWait() {
    return Obx(() {
      return state.gameStep.value == 0
          ? Container(
              color: const Color(0xff23192B),
              child: Column(
                children: [
                  Container(
                      width: 375.w,
                      margin: EdgeInsets.only(top: state.statusBarHeight.value),
                      height: 66.w,
                      child: Image.asset(
                          fit: BoxFit.fill,
                          assetPath("poison_toolbar_bg.webp"))),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                            left: 0,
                            top: 0,
                            right: 0,
                            bottom: 0,
                            child: Image.asset(
                                repeat: ImageRepeat.repeat,
                                assetPath("poison_gride_bg.webp"))),
                        Positioned(
                          top: 96.w,
                          child: Obx(() => _buildHead(
                              (userManager.user?.other_user?.head ?? ""),
                              userManager.user?.otherDefaultHead() ?? "",
                              state.otherIsJoin.value)),
                        ),
                        Positioned(
                          bottom: 96.w,
                          child: Obx(() => _buildHead(
                              userManager.user?.head ?? "",
                              userManager.user?.defaultHead() ?? "",
                              true)),
                        ),
                        if (!state.otherIsJoin.value)
                          Positioned(
                              right: 10.w,
                              bottom: 30.w,
                              child: GestureDetector(
                                onTap: () {
                                  logic.shareGame();
                                },
                                child: Image.asset(
                                    width: 85.w,
                                    height: 79.w,
                                    fit: BoxFit.fill,
                                    assetPath("poison_share_icon.webp")),
                              )),
                        if (state.otherIsJoin.value)
                          Positioned(
                              left: 0,
                              top: 0,
                              right: 0,
                              bottom: 0,
                              child: LottieBuilder.asset(
                                fit: BoxFit.fill,
                                "assets/lottie/poison_vs/data.json",
                                repeat: false,
                                animate: true,
                              )),
                      ],
                    ),
                  ),
                  Transform(
                    transform: Matrix4.rotationX(pi),
                    alignment: Alignment.center,
                    child: Image.asset(
                        height: 66.w,
                        fit: BoxFit.fill,
                        assetPath("poison_toolbar_bg.webp")),
                  )
                ],
              ),
            )
          : SizedBox();
    });
  }

  _buildHead(String head, String defaultHead, bool onLine) {
    return SizedBox(
      height: 163.w,
      width: 150.w,
      child: Stack(
        children: [
          Positioned(
            top: 35.w,
            right: 11.w,
            left: 11.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 18.w,
                  right: 10.w,
                  top: 14.w,
                  bottom: 14.w,
                  child: CachedNetworkImage(
                    imageUrl: head,
                    fit: BoxFit.fill,
                    errorWidget: (context, error, stackTrace) {
                      return Image.asset(
                          fit: BoxFit.fill,
                          width: 52.w,
                          height: 52.w,
                          defaultHead);
                    },
                  ),
                ),
                Image.asset(
                  assetPath("poison_head_border.webp"),
                  width: 128.w,
                  height: 128.w,
                  fit: BoxFit.fill,
                )
              ],
            ),
          ),
          Positioned(
              top: 0,
              right: 6.w,
              child: Container(
                width: 54.w,
                alignment: Alignment.center,
                height: 32.w,
                padding: EdgeInsets.only(bottom: 4.w),
                decoration: BoxDecoration(
                  image: onLine
                      ? DecorationImage(
                          image:
                              AssetImage(assetPath("poison_online_word.webp")),
                          fit: BoxFit.fill)
                      : DecorationImage(
                          image:
                              AssetImage(assetPath("poison_offline_word.webp")),
                          fit: BoxFit.fill),
                ),
                child: Text(
                  onLine ? "在线" : "离线",
                  style: TextStyle(
                      fontSize: 14.sp, color: const Color(0xff7C565B)),
                ),
              )),
          Positioned(
              top: 37.w,
              right: 0,
              child: Container(
                width: 25.w,
                height: 25.w,
                decoration: BoxDecoration(
                    image: onLine
                        ? DecorationImage(
                            image: AssetImage(
                                assetPath("poison_online_circle.webp")),
                            fit: BoxFit.fill)
                        : DecorationImage(
                            image: AssetImage(
                                assetPath("poison_offline_circle.webp")),
                            fit: BoxFit.fill)),
              )),
        ],
      ),
    );
  }

  Widget _buildToolBar(BuildContext context) {
    return Positioned(
        top: state.statusBarHeight.value,
        left: 0,
        right: 0,
        height: 66.w,
        child: Container(
          padding: EdgeInsets.only(bottom: 10.w),
          child: Stack(alignment: Alignment.center, children: [
            Positioned(
                left: 10.w,
                child: GestureDetector(
                  onTap: () {
                    logic.stopGame();
                  },
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    child: Image.asset(
                        width: 26.w,
                        height: 26.w,
                        assetPath("poison_back.webp")),
                  ),
                )),
            Center(
              child: Obx(() => GestureDetector(
                    onTap: () {
                      if (state.gameStep.value != 0) {
                        logic.showRuleDialog();
                      }
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Image.asset(
                            fit: BoxFit.fill,
                            width: 172.w,
                            height: 23.w,
                            assetPath("poison_title.webp")),
                        if (state.gameStep.value != 0)
                          Image.asset(
                              fit: BoxFit.fill,
                              width: 15.w,
                              height: 14.w,
                              assetPath("poison_rule_enter_icon.webp"))
                      ],
                    ),
                  )),
            )
          ]),
        ));
  }
}

class FoodWidget extends StatefulWidget {
  final foodImg;
  final bool isAnimating;
  final bool isMyPoison;
  final Function onTab;

  const FoodWidget({
    Key? key,
    required this.isAnimating,
    required this.isMyPoison,
    required this.foodImg,
    required this.onTab,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return FoodWidgetState();
  }
}

class FoodWidgetState extends State<FoodWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool showFinger = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.9), weight: 0.5),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.0), weight: 0.5),
    ]).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant FoodWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 当动画状态改变时执行动画
    if (widget.isAnimating && !oldWidget.isAnimating) {
      setState(() {
        showFinger = true;
      });
      Future.delayed(const Duration(milliseconds: 1000), () {
        setState(() {
          showFinger = false;
        });
      });
      Future.delayed(const Duration(milliseconds: 800), () {
        _safeRunAnimation();
      });
    }
  }

  void _safeRunAnimation() {
    try {
      if (_controller.isAnimating) {
        _controller.stop();
      }

      _controller
        ..reset()
        ..forward().catchError((e) {
          if (mounted) {
            _controller.reset();
          }
        }).whenComplete(() {
          if (mounted) {
            _controller.reset();
          }
        });
    } catch (e) {
      // 捕获所有可能的动画异常
      if (mounted) {
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _safeRunAnimation();
        widget.onTab();
      },
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Transform.scale(
                scale: _animation.value,
                child: child,
              );
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (widget.isMyPoison)
                  Positioned(
                    top: 0,
                    right: 0,
                    left: 0,
                    bottom: 0,
                    child: Image.asset(
                        fit: BoxFit.fill,
                        assetPath("poison_food_item_bg.webp")),
                  ),
                Positioned(
                  top: 2.w,
                  right: 5.w,
                  left: 4.w,
                  bottom: 5.w,
                  child: Image.asset(
                      fit: BoxFit.fill, assetPath("poison_food_bg.webp")),
                ),
                Positioned(
                  left: 15.w,
                  right: 15.w,
                  bottom: 15.w,
                  top: 15.w,
                  child:
                      Image.asset(fit: BoxFit.fill, assetPath(widget.foodImg)),
                )
              ],
            ),
          ),
          if (showFinger)
            Positioned(
              top: 28.w,
              left: 35.w,
              child: AnimationWidget(
                  duration: const Duration(milliseconds: 300),
                  start: 1,
                  revers: true,
                  repeatCount: 4,
                  end: 0.9, (context, animation) {
                return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: animation.value,
                        alignment: Alignment.topLeft,
                        child: Image.asset(
                            width: 43.w,
                            height: 44.w,
                            fit: BoxFit.fill,
                            assetPath("poison_food_finger.webp")),
                      );
                    });
              }),
            ),
        ],
      ),
    );
  }
}
