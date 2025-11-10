import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * 答题结果
 */
class ActChatGuessResultMessageForService
    extends GroupChatBase<RCIMIWCustomMessage> {
  ActChatGuessResultMessageForService(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage, this.showReadStatus = true})
      : super(message, lastMessage: lastMessage);

  var showReadStatus = true;

  @override
  Widget createChatContent() {
    return createChatItem(message);
  }

  @override
  bool canShowReadStatus() {
    return showReadStatus;
  }

  Widget createChatItem(RCIMIWCustomMessage message) {
    final context = message.fields?["context"];
    final contextJson = jsonDecode(context);
    final msgFields = contextJson["msgFields"] as Map;
    final answer = msgFields?["answer"] ?? "";
    final isCorrect = msgFields?["isCorrect"] == true;

    final send = message.direction == RCIMIWMessageDirection.send;
    return UnconstrainedBox(
      child: Container(
          height: forShare ? 43.w : 48.w,
          padding: EdgeInsets.only(left: 20.w, right: 20.w),
          alignment: Alignment.center,
          decoration: DashDecoration(
            color: Colors.white,
            radius: Radius.circular(forShare ? 14.w : 16.w),
            lineColor:
                isCorrect ? const Color(0xffb6e774) : const Color(0xfff45c50),
          ),
          child: Row(
              spacing: 4.w,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  send ? "我的回答:${answer}" : "Ta的回答:${answer}",
                  style: TextStyle(
                      fontSize: forShare ? 13.sp : 14.sp,
                      color: Color(0xff6c6058)),
                ),
                Image.asset(
                    width: forShare ? 22.w : 24.w,
                    height: forShare ? 22.w : 24.w,
                    fit: BoxFit.fill,
                    assetPath(isCorrect
                        ? "act_answer_correct.webp"
                        : "act_answer_wrong.webp"))
              ])),
    );
  }
}
