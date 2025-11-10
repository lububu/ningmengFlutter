import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../chat_items/GroupChatBase.dart';

/**
 * 语音聊天项
 */
class ActChatAudioMessageForDetailRong
    extends GroupChatBase<RCIMIWVoiceMessage> {
  ActChatAudioMessageForDetailRong(RCIMIWVoiceMessage message,
      {RCIMIWMessage? lastMessage})
      : super(message, lastMessage: lastMessage);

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
  late AnimationController _controller;
  var remoteUrl = "";
  var duration = 1;

  @override
  initState() {
    super.initState();
    _controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.value = 1;
    });

    duration = widget.message.duration??1;
  }

  bool play = false;

  @override
  dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final send = widget.message.direction == RCIMIWMessageDirection.send;
    return GestureDetector(
      onTap: () {},
      child: Row(
        spacing: 7.w,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              alignment: Alignment.center,
              height: 50.h,
              width: 107.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(send
                      ? ('assets/images/chat_for_guess_right.webp')
                      : ('assets/images/chat_for_guess_left.webp')),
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
