import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../sayAndGuess/utils/VoiceControlMixin.dart';
import 'GroupChatBase.dart';

/**
 * 语音聊天项
 */
class ActChatAudioMessageForService extends GroupChatBase<RCIMIWCustomMessage> {
  VoiceControlMixin? voiceControl;

  ActChatAudioMessageForService(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage, this.voiceControl})
      : super(message, lastMessage: lastMessage);

  @override
  Widget createChatContent() {
    return AudioMessageItem(
      message,
      voiceControl: voiceControl,
    );
  }

  @override
  bool canShowReadStatus() {
    return false;
  }
}

class AudioMessageItem extends StatefulWidget {
  RCIMIWCustomMessage message;
  VoiceControlMixin? voiceControl;

  AudioMessageItem(this.message, {this.voiceControl})
      : super(key: ValueKey(message.messageId));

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

  StreamSubscription<RCIMIWMessage?>? _playSubscription;

  @override
  initState() {
    super.initState();
    _controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.value = 1;
    });

    final contextStr = widget.message.fields?["context"] ?? "";
    if (contextStr.isNotEmpty) {
      final json = jsonDecode(contextStr);
      setState(() {
        remoteUrl = json["remoteUrl"];
        duration = json["duration"];
      });
    }
    _playSubscription = widget.voiceControl?.audioPlayMessageId.listen((v) {
      if (v != null && v == widget.message) {
        _controller.repeat();
      } else {
        _controller.stop();
        _controller.value = 1;
      }
    });
  }

  _playAudio() {
    if (remoteUrl.isEmpty) {
      MyToastUtil.showFormalToast("语音消息已过期");
      return;
    }
    if (_controller.isAnimating) {
      widget.voiceControl?.stopAudio();
      return;
    }
    widget.voiceControl?.playAudio(remoteUrl, widget.message);
  }

  @override
  dispose() {
    _controller.dispose();
    _playSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
