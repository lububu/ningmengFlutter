import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../user/user_center.dart';
import '../../contact_logic.dart';

class ChatRefrenceAudioMessage extends StatefulWidget {
  RCIMIWVoiceMessage message;
  String nickName;
  String myCode;

  ChatRefrenceAudioMessage(this.message, this.nickName, this.myCode)
      : super(key: ValueKey(message.messageId));

  @override
  State<StatefulWidget> createState() {
    return AudioMessageItemState();
  }
}

class AudioMessageItemState extends State<ChatRefrenceAudioMessage>
    with SingleTickerProviderStateMixin {
  ContactLogic logic = Get.find<ContactLogic>();
  late AnimationController _controller;
  StreamSubscription<String>? _playSubscription;

  final userManager = Get.find<UserManager>();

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
    final isMe = widget.message.senderUserId == widget.myCode;
    final senderName = isMe
        ? (userManager.user?.name ?? "")
        : (userManager.user?.other_user?.name ?? "");
    return GestureDetector(
      onTap: () {
        _playAudio();
      },
      child: Container(
          alignment: Alignment.center,
          child: isMe
              ? Row(
                  spacing: 3.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "${senderName}：${duration}\"",
                      style: const TextStyle(
                          color: ColorUtil.color_7D565B, fontSize: 11),
                    ),
                    LottieBuilder.asset(
                      "assets/lottie/audio_play/data.json",
                      repeat: true,
                      animate: false,
                      width: 12.w,
                      height: 12.w,
                      controller: _controller,
                    )
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "${senderName}：",
                      style: const TextStyle(
                          color: ColorUtil.color_7D565B, fontSize: 11),
                    ),

                    ///镜像
                    Transform(
                      transform: Matrix4.identity()
                        ..translate(12.w)
                        ..rotateY(pi),
                      child: LottieBuilder.asset(
                        "assets/lottie/audio_play/data.json",
                        repeat: true,
                        animate: false,
                        width: 12.w,
                        height: 12.w,
                        controller: _controller,
                      ),
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      "${duration}\"",
                      style: const TextStyle(
                          color: ColorUtil.color_7D565B, fontSize: 11),
                    ),
                  ],
                )),
    );
  }
}
