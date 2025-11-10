import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/common/photo_data.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/contact/data/chat_items/chat_refrence_audio_message.dart';
import 'package:mika/view/contact/data/widget/chat_word_detail.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import 'message_type.dart';

abstract class ChatNormalBase<T extends RCIMIWMessage> extends StatelessWidget {
  final RCIMIWMessage? referenceMessage;
  final T message;

  ChatNormalBase(
    this.message,
    this.referenceMessage,
  );

  bool canShowReadStatus() {
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 18.w, right: 18.w),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          createDate(),
          if (message.needShowTime()) createTime(),
          const SizedBox(
            height: 10,
          ),
          Align(
            alignment: message.direction == RCIMIWMessageDirection.send
                ? Alignment.topRight
                : Alignment.topLeft,
            child: Column(
              crossAxisAlignment:
                  message.direction == RCIMIWMessageDirection.send
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (message.direction == RCIMIWMessageDirection.send &&
                        canShowReadStatus())
                      readStatus(),
                    GestureDetector(
                      onLongPress: () {
                        if (Get.isRegistered<ContactLogic>()) {
                          Get.find<ContactLogic>().handleMessage(message);
                          print("有实体");
                        } else {
                          print("无实体");
                        }
                      },
                      child: createChatContent(),
                    )
                  ],
                ),
                IntrinsicWidth(
                  child: createReferenceWidget(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget readStatus() {
    final read = message.sentStatus == RCIMIWSentStatus.read;
    if (read) {
      return Container(
        margin: EdgeInsets.only(top: 1.w),
        child: const Text(
          "已读",
          style: TextStyle(color: Color(0xFFD5CCBB), fontSize: 11),
        ),
      );
    }
    return Container(
      margin: EdgeInsets.only(top: 1.w),
      child: const Text(
        "未读",
        style: TextStyle(color: Color(0xFFE7B044), fontSize: 11),
      ),
    );
  }

  Widget createChatContent();

  Widget createDate() {
    return const SizedBox();
  }

  Widget createTime() {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        message.getMessageSendTime(),
        style: const TextStyle(color: Color(0x806C6058), fontSize: 12),
      ),
    );
  }

  final textStyle = const TextStyle(
    fontWeight: FontWeight.w600,
    color: Color(0xFF6C6058),
    fontSize: 14,
  );

  Widget createReferenceWidget() {
    if (referenceMessage == null) {
      return SizedBox();
    }
    final send = message.direction == RCIMIWMessageDirection.send;
    final ur = Get.find<UserManager>().user;
    //文本内容
    final contentStr = "\"${send ? (ur?.name) : (ur?.other_user?.name)}\"：";

    return Container(
      height: 24.w,
      margin: EdgeInsets.only(top: 6.w),
      constraints: BoxConstraints(
        maxWidth: 257.w,
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.only(left: 8.w, right: 8.w),
      decoration: BoxDecoration(
          color: const Color(0xffFFF3DB),
          borderRadius: BorderRadius.circular(8)),
      child: _buildContent(contentStr,ur?.code??"", referenceMessage),
    );
  }

  Widget _buildContent(String nickName,String myCode, RCIMIWMessage? message) {
    if (message == null) {
      return const SizedBox();
    }

    if (message.messageType == RCIMIWMessageType.image) {
      final msg = message as RCIMIWImageMessage;
      final thumb = base64Decode(msg.thumbnailBase64String ?? "");
      final local = message.local?.replaceFirst("file//", "") ?? "";
      return GestureDetector(
        onTap: () {
          _showDetail(message);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 3.w,
          children: [
            Text(
              nickName,
              style: textStyle,
            ),
            (thumb?.isNotEmpty == true)
                ? Image.memory(
                    thumb,
                    fit: BoxFit.cover,
                    height: 20.w,
                    width: 20.w,
                  )
                : Image.file(
                    File(local),
                    height: 20.w,
                    fit: BoxFit.cover,
                    width: 20.w,
                  )
          ],
        ),
      );
    } else if (message.messageType == RCIMIWMessageType.text) {
      return GestureDetector(
        onTap: () {
          _showWordDetail((message as RCIMIWTextMessage).text);
        },
        child: Text(
          "${nickName} ${((message as RCIMIWTextMessage).text ?? "")}",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF7D565B),
            fontSize: 11,
          ),
        ),
      );
    } else if (message.messageType == RCIMIWMessageType.voice) {
      final msg = (message as RCIMIWVoiceMessage);
      return ChatRefrenceAudioMessage(msg, nickName,myCode);
    } else if (message.messageType == RCIMIWMessageType.custom &&
        (message as RCIMIWCustomMessage).identifier == EMOJI_MESSAGE) {
      final emoji = message.fields?["emoji"];
      return GestureDetector(
        onTap: () {
          _showEmojiDetail(emoji);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 3.w,
          children: [
            Text(
              nickName,
              style: textStyle,
            ),
            CachedNetworkImage(
              width: 20.w,
              imageUrl: emoji,
              fit: BoxFit.cover,
              height: 20.w,
            )
          ],
        ),
      );
    }
    return SizedBox();
  }

  _showDetail(RCIMIWImageMessage message) {
    if (message.remote?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(url: message.remote));
      map["data"] = list;
      Get.toNamed(Routes.photoViewNew, arguments: map);
      return;
    }

    if (message.local?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(path: message.local));
      map["data"] = list;
      Get.toNamed(Routes.photoViewNew, arguments: map);
      return;
    }
  }

  _showEmojiDetail(String? emoji) {
    if (emoji?.isNotEmpty == true) {
      final map = <String, dynamic>{};
      final list = <PhotoData>[];
      list.add(PhotoData(url: emoji));
      map["data"] = list;
      map["emoji"] = "true";
      Get.toNamed(Routes.photoViewNew, arguments: map);
      return;
    }
  }

  _showWordDetail(String? text) {
    print("显示文案:${text}");
    if (text?.isNotEmpty == true) {
      Get.dialog(ChatWordDetail(text!),
          barrierColor: Colors.transparent,
          useSafeArea: false,
          barrierDismissible: true);
    }
  }
}
