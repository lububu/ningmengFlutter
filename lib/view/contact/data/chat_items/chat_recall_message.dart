import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/contact/data/chat_items/chat_normal_base.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

/**
 * 撤回消息
 */
class RecallMessage extends ChatNormalBase<RCIMIWRecallNotificationMessage> {
  RecallMessage(RCIMIWRecallNotificationMessage message,
      {RCIMIWMessage? referenceMessage})
      : super(message, referenceMessage);

  @override
  Widget createChatContent() {
    final send = message.direction == RCIMIWMessageDirection.send;
    final ur = Get.find<UserManager>().user;
    //文本内容
    final contentStr =
        "\"${send ? (ur?.name) : (ur?.other_user?.name)}\" 撤回一条消息";

    return Container(
      width: 339.w,
      alignment: Alignment.center,
      child: Text(
        contentStr,
        style: const TextStyle(
          color: Color(0xFFD5CCBB),
          fontSize: 11,
        ),
      ),
    );
  }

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
}
