import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/common/photo_data.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../contact/data/chat_items/chat_img_message.dart';
import 'GroupChatBase.dart';

/**
 * 图片聊天item
 */
class ActChatImageMessage extends GroupChatBase<RCIMIWImageMessage> {
  ActChatImageMessage(RCIMIWImageMessage message, {RCIMIWMessage? lastMessage})
      : super(message, lastMessage: lastMessage);

  @override
  Widget createChatContent() {
    return createChatItem(message);
  }

  _showDetail(RCIMIWImageMessage message) {
    if (message.remote?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(url: message.remote));
      map["data"] = list;
      Get.toNamed(Routes.photoView, arguments: map);
      return;
    }

    if (message.local?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(path: message.local));
      map["data"] = list;
      Get.toNamed(Routes.photoView, arguments: map);
      return;
    }
  }

  Widget createChatItem(RCIMIWImageMessage message) {
    final local = message.local?.replaceFirst("file//", "")?.replaceFirst("file://", "") ?? "";
    final remote = message.remote;
    final send = message.direction == RCIMIWMessageDirection.send;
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
              imageUrl: remote!,
              height: 135.w,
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
