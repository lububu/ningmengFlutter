import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'GroupChatBase.dart';

/**
 * 你说我猜答题结果
 */
class SayAndGuessResultMessage
    extends GroupChatBase<RCIMIWCustomMessage> {
  SayAndGuessResultMessage(RCIMIWCustomMessage message,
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
    return UnconstrainedBox(
      child: Container(
          height: 118.w,
          width: 151.w,
          alignment: Alignment.center,
          decoration: DashDecoration(
            color: Colors.white,
            radius: Radius.circular(16.w),
            lineColor:
                isCorrect ? const Color(0xffb6e774) : const Color(0xfff45c50),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 16.w,
                top: 13.w,
                child: Text(
                  send ? "我选择" : "Ta选择",
                  style: TextStyle(
                      fontSize: 13.sp,
                      height: 1,
                      color: const Color(0xff845D5B)),
                ),
              ),
              Positioned(
                  right: 27.w,
                  top: 9.w,
                  child: Image.asset(
                      width: 17.w,
                      height: 17.w,
                      fit: BoxFit.fill,
                      assetPath(isCorrect
                          ? "act_answer_correct.webp"
                          : "act_answer_wrong.webp"))),
              Positioned(
                  left: 11.w,
                  right: 11.w,
                  top: 34.w,
                  bottom: 11.w,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w),
                        border: Border.all(
                            color: const Color(0xFFE3e3e3), width: 1.w)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9.w),
                      child: CachedNetworkImage(
                        imageUrl:
                           answer,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ))
            ],
          )),
    );
  }
}
