import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/data/chat_items/chat_base.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * 答题结果
 */
class ActChatGuessResultMessage extends GroupChatBase<RCIMIWCustomMessage> {
  ActChatGuessResultMessage(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage})
      : super(message, lastMessage: lastMessage);

  @override
  Widget createChatContent() {
    return createChatItem(message);
  }
  bool canShowReadStatus() {
    return false;
  }
  Widget createChatItem(RCIMIWCustomMessage message) {
    final answer = message.fields?["answer"] ?? "";
    final isCorrect = (message.fields?["isCorrect"]?.toString() == "true");

    final send = message.direction == RCIMIWMessageDirection.send;
    return UnconstrainedBox(child: Container(
        height: 48.w,
        padding: EdgeInsets.only(left: 20.w, right: 20.w),
        alignment: Alignment.center,
        decoration: DashDecoration(
          color: Colors.white,
          radius: Radius.circular(16.w),
          lineColor: isCorrect? const Color(0xffb6e774): const Color(0xfff45c50),
        ),
        child: Row(
            spacing: 4.w,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment:CrossAxisAlignment.center,
            children: [
              Text(
                send ? "我的回答:${answer}" : "Ta的回答:${answer}",
                style: TextStyle(fontSize: 14.sp, color: Color(0xff6c6058)),
              ),
              Image.asset(
                  width: 24.w,
                  height: 24.w,
                  fit: BoxFit.fill,
                  assetPath(isCorrect
                      ? "act_answer_correct.webp"
                      : "act_answer_wrong.webp"))
            ])),);
  }
}
