import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/timeUtils.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/data/chat_items/chat_base.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * 文字聊天item
 */
class ActChatTextMessage extends GroupChatBase<RCIMIWTextMessage> {
  ActChatTextMessage(RCIMIWTextMessage message, {RCIMIWMessage? lastMessage})
      : super(message, lastMessage: lastMessage);

  @override
  Widget createChatContent() {
    return IntrinsicWidth(
      child: createChatItem(message),
    );
  }

  final textStyle = const TextStyle(
    fontWeight: FontWeight.w600,
    color: Color(0xFF6C6058),
    fontSize: 14,
  );

  //最大宽度
  final maxWidth = 260.w;

  Widget createChatItem(RCIMIWTextMessage message) {
    final send = message.direction == RCIMIWMessageDirection.send;
    //文本内容
    final contentStr = message.text ?? "";

    //是否多行
    final bool isMultiline = isTextMultiline(contentStr, textStyle, maxWidth);

    return Container(
      padding: const EdgeInsets.only(left:32,right: 32,top: 10,bottom: 10 ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(send
              ? ('assets/images/chat_for_guess_right.webp')
              : ('assets/images/chat_for_guess_left.webp')),
          fit: BoxFit.fill,
          centerSlice: isMultiline ? const Rect.fromLTRB(40, 24, 60, 26) : null,
        ),
      ),
      constraints: BoxConstraints(
          minHeight: 50.h, // 设置最小高度
          minWidth: 107.w,
          maxWidth: maxWidth),
      child: Text(
        "${message.text}",
        style: textStyle,
      ),
    );
  }

  ///判断文本是否多行  这里判断 需要大于两行 才拉伸图片
  bool isTextMultiline(String text, TextStyle style, double maxWidth) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: null, // 不限制行数
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    return textPainter.computeLineMetrics().length > 2;
  }
}
