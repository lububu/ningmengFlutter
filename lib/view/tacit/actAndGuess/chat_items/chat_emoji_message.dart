import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * emoji聊天项
 */
class ActChatEmojiMessage extends GroupChatBase<RCIMIWCustomMessage> {
  ActChatEmojiMessage(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage, this.showReadStatus = true})
      : super(message, lastMessage: lastMessage);

  var showReadStatus = true;

  @override
  bool canShowReadStatus() {
    return showReadStatus;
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
            height:forShare? 70.w: 124.w,
            emoji,
          ),
        ]));
  }
}
