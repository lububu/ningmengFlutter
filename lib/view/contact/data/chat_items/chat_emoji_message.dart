import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/phone/logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../route/Routes.dart';
import '../../../common/photo_data.dart';
import 'chat_normal_base.dart';

/**
 * emoji聊天项
 */
class ChatEmojiMessage extends ChatNormalBase<RCIMIWCustomMessage> {
  ChatEmojiMessage(RCIMIWCustomMessage message,
      {RCIMIWMessage? referenceMessage})
      : super(message, referenceMessage);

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
          GestureDetector(
            onTap: () {
              _showDetail(emoji);
            },
            child: Image.network(
              height: 124.w,
              emoji,
            ),
          ),
        ]));
  }

  _showDetail(String? emojiUrl) {
    Get.find<ContactLogic>().showImageDetail(message);
  }
}
