import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/data/chat_items/chat_normal_base.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../contact_logic.dart';

/**
 * 图片聊天item
 */
class ChatImageMessage extends ChatNormalBase<RCIMIWImageMessage> {
  ChatImageMessage(RCIMIWImageMessage message,
      {RCIMIWMessage? referenceMessage})
      : super(message, referenceMessage);

  @override
  Widget createChatContent() {
    return createChatItem(message);
  }

  _showDetail(RCIMIWImageMessage message) {
    Get.find<ContactLogic>().showImageDetail(message);
  }

  Widget createChatItem(RCIMIWImageMessage message) {
    final local = message.local?.replaceFirst("file//", "")?.replaceFirst("file://", "") ?? "";
    final remote = message.remote;
    return Container(
        child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: GestureDetector(
        onTap: () => _showDetail(message),
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            (local.isNotEmpty == true)
                ? Image.file(
                    File(local),
                    height: 135.w,
                  )
                : CachedNetworkImage(
                    imageUrl: remote??"",
                    height: 135.w,
              errorWidget: (context, url, error) => const SizedBox(),
                  ),
            _buildUnSuccess(message)
          ],
        ),
      ),
    ));
  }

  _buildUnSuccess(RCIMIWImageMessage message) {
    final send = message.direction == RCIMIWMessageDirection.send;
    final sentStatus = message.sentStatus;
    if (!send || sentStatus != RCIMIWSentStatus.sending) {
      return const SizedBox();
    }

    return Positioned.fill(
        child: Container(
      height: 135.w,
      decoration: const BoxDecoration(color: Color(0x99000000)),
      child: const LoadingWidget(),
    ));
  }
}

class LoadingWidget extends StatefulWidget {
  const LoadingWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return LoadingState();
  }
}

class LoadingState extends State<LoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller; // 动画控制器

  @override
  void initState() {
    super.initState();

    // 初始化动画控制器
    _controller = AnimationController(
      vsync: this, // 必须传入 vsync（通过 mixin 提供）
      duration: const Duration(seconds: 3), // 旋转一圈的时长
    )..repeat(); // 启动无限循环
  }

  @override
  void dispose() {
    _controller.dispose(); // 释放控制器资源
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: Tween(begin: 0.0, end: 1.0).animate(_controller), // 0到1代表一圈
      child: Image.asset("assets/images/chat_img_loading.png"),
    );
  }
}
