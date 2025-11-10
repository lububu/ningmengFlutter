import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../core/widget/datetime_picker/date_format.dart';
import '../../contact/data/chat_items/chat_base.dart';

/// emoji聊天项
class ChatEmojiMessage extends ChatBase<RCIMIWCustomMessage> {
  ChatEmojiMessage(RCIMIWCustomMessage message, {RCIMIWMessage? lastMessage})
      : super(message, lastMessage: lastMessage);
  @override
  bool canShowReadStatus() {
    return false;
  }

  @override
  Widget createDate() {
    return const SizedBox();
  }
  @override
  Widget createTime() {
    return const SizedBox();
  }
  @override
  Widget createChatContent() {
    return createChatItem(message);
  }

  Widget createChatItem(RCIMIWCustomMessage message) {
    final emoji = message.fields?["emoji"];

    final send = message.direction == RCIMIWMessageDirection.send;
    return Container(
        child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment:
                send ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Image.network(
                height: 124.w,
                emoji,
              ),
            ]));
  }
}
