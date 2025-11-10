import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/common/photo_data.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * 图片聊天item
 */
class ChatImageMessageForService extends GroupChatBase<RCIMIWCustomMessage> {
  ChatImageMessageForService(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage, this.showReadStatus = true})
      : super(message, lastMessage: lastMessage);

  var showReadStatus = true;

  Uint8List? thumb;
  var url = "";

  @override
  bool canShowReadStatus() {
    return showReadStatus;
  }
  @override
  Widget createChatContent() {
    return createChatItem(message);
  }

  _showDetail(RCIMIWCustomMessage message) {
    if (url?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(url: url));
      map["data"] = list;
      Get.toNamed(Routes.photoView, arguments: map);
      return;
    }
  }

  Widget createChatItem(RCIMIWCustomMessage message) {
    final data = (message.fields?["context"] ?? "") as String;
    if (data.isEmpty) {
      return SizedBox();
    }
    final jsonData = jsonDecode(data);
    thumb = base64Decode(jsonData["content"] ?? "");
    url = (jsonData["imageUri"] ?? "");
    return Container(
        child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: GestureDetector(
        onTap: () => _showDetail(message),
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            (thumb?.isNotEmpty == true)
                ? Image.memory(
                    thumb!,
                    height:forShare? 121.w: 135.w,
                  )
                : SizedBox(),
          ],
        ),
      ),
    ));
  }
}
