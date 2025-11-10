import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/view/contact/data/chat_items/chat_base.dart';
import 'package:rongcloud_im_wrapper_plugin/src/rongcloud_im_classes.dart';

abstract class GroupChatBase<T extends RCIMIWMessage> extends ChatBase<T> {
  GroupChatBase(super.message, {super.lastMessage});
  var forShare = false;
  @override
  Widget createDate() {
    return const SizedBox();
  }

  String getMessageSendTime() {
    final sentTime = message.sentTime;
    final time = DateTime.fromMillisecondsSinceEpoch(sentTime!);
    if (time.isToday()) {
      final format = DateFormat("HH:mm");
      return format.format(time);
    }
    if (DateTime.now().intervalOfNaturalDay(time) == 1) {
      final format = DateFormat("HH:mm");
      return "昨天 ${format.format(time)}";
    }
    final format = DateFormat("yyyy-MM-dd HH:mm");
    return format.format(time);
  }

  @override
  Widget createTime() {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        getMessageSendTime(),
        style: const TextStyle(color: Color(0x806C6058), fontSize: 12),
      ),
    );
  }
}
