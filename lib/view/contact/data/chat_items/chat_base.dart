import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'chat_text_message.dart';
import '../../../witch_poison/chatItem/chat_text_message.dart';

abstract class ChatBase<T extends RCIMIWMessage> extends StatelessWidget {
  final T message;
  final RCIMIWMessage? lastMessage;

  ChatBase(this.message, {this.lastMessage});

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
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onLongPress: () {

                  },
                  child: createChatContent(),
                ),
                if (message.direction == RCIMIWMessageDirection.send &&
                    canShowReadStatus())
                  readStatus(),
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
    return (!message.sameDay(lastMessage))
        ? DateWidget(time: message.sentTime)
        : const SizedBox();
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
}


