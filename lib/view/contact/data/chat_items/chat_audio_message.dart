import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/view/contact/data/chat_items/chat_normal_base.dart';
import 'package:mika/view/contact/data/message_wrapper.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../contact_logic.dart';

/**
 * 语音聊天项
 */
class ChatAudioMessage extends ChatNormalBase<RCIMIWVoiceMessage> {
  ChatAudioMessage(RCIMIWVoiceMessage message, {RCIMIWMessage? referenceMessage})
      : super(message, referenceMessage);
  ContactLogic logic = Get.find<ContactLogic>();

  @override
  Widget createChatContent() {
    return AudioMessageItem(message);
  }

  @override
  bool canShowReadStatus() {
    return false;
  }
}

class AudioMessageItem extends StatefulWidget {
  RCIMIWVoiceMessage message;

  AudioMessageItem(
    this.message,
  ) : super(key: ValueKey(message.messageId));

  @override
  State<StatefulWidget> createState() {
    return AudioMessageItemState();
  }
}

class AudioMessageItemState extends State<AudioMessageItem>
    with SingleTickerProviderStateMixin {
  ContactLogic logic = Get.find<ContactLogic>();
  late AnimationController _controller;
  StreamSubscription<String>? _playSubscription;

  @override
  initState() {
    super.initState();
    _controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.value = 1;
    });
    _playSubscription = logic.state.audioPlayMessageId.listen((v) {
      if (v.isNotEmpty && v == widget.message.messageUId) {
        _controller.repeat();
      } else {
        _controller.stop();
        _controller.value = 1;
      }
    });
  }

  bool play = false;

  _playAudio() {
    if (_controller.isAnimating) {
      logic.stopAudio();
      return;
    }
    logic.playAudio(widget.message, () {});
  }

  @override
  dispose() {
    _controller.dispose();
    _playSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = widget.message.duration;
    final send = widget.message.direction == RCIMIWMessageDirection.send;

    return GestureDetector(
      onTap: () {
        _playAudio();
      },
      child: Row(
        spacing: 7.w,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              alignment: Alignment.center,
              height: 82.h,
              width: 107.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(send
                      ? ('assets/images/mine_feedback_right_d_bg.png')
                      : ('assets/images/mine_feedback_left_d_bg.png')),
                  fit: BoxFit.fill,
                ),
              ),
              child: send
                  ? Row(
                      spacing: 3.w,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${duration}\"",
                          style: const TextStyle(
                              color: ColorUtil.color_6C6058, fontSize: 14),
                        ),
                        LottieBuilder.asset(
                          "assets/lottie/audio_play/data.json",
                          repeat: true,
                          animate: false,
                          width: 20.w,
                          height: 20.w,
                          controller: _controller,
                        )
                      ],
                    )
                  : Row(
                      spacing: 3.w,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ///镜像
                        Transform(
                          transform: Matrix4.identity()
                            ..translate(20.w)
                            ..rotateY(pi),
                          child: LottieBuilder.asset(
                            "assets/lottie/audio_play/data.json",
                            repeat: true,
                            animate: false,
                            width: 20.w,
                            height: 20.w,
                            controller: _controller,
                          ),
                        ),
                        Text(
                          "${duration}\"",
                          style: const TextStyle(
                              color: ColorUtil.color_6C6058, fontSize: 14),
                        )
                      ],
                    )),
          if (!send &&
              widget.message.receivedStatus != RCIMIWReceivedStatus.listened)
            Container(
              width: 8.w,
              height: 8.w,
              decoration: const ShapeDecoration(
                  shape: CircleBorder(), color: Color(0xffF45C50)),
            )
        ],
      ),
    );
  }
}
