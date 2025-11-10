import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/timeUtils.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/data/chat_items/chat_normal_base.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

/**
 * 文字聊天item
 */
class ChatTextMessage extends ChatNormalBase<RCIMIWTextMessage> {
  ChatTextMessage(RCIMIWTextMessage message, {RCIMIWMessage? referenceMessage})
      : super(message, referenceMessage);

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
      padding: const EdgeInsets.all(20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(send
              ? (isMultiline
                  ? 'assets/images/mine_feedback_right_d_bg.png'
                  : 'assets/images/mine_feedback_right_d_bg.png')
              : (isMultiline
                  ? 'assets/images/mine_feedback_left_d_bg.png'
                  : 'assets/images/mine_feedback_left_d_bg.png')),
          fit: BoxFit.fill,
          centerSlice: isMultiline ? const Rect.fromLTRB(40, 45, 60, 46) : null,
        ),
      ),
      constraints: BoxConstraints(
          minHeight: 80.h, // 设置最小高度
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

class DateWidget extends StatelessWidget {
  final int? time;

  const DateWidget({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    UserManager userCenter = Get.find<UserManager>();
    final date = DateTime.fromMillisecondsSinceEpoch(
        time ?? DateTime.now().microsecondsSinceEpoch);
    final bindTime = userCenter.user?.mika?.start_time;
    var count = 1;
    if (bindTime?.isNotEmpty == true) {
      final createTime = DateTime.parse(bindTime!);
      // final now = DateTime.now();
      //计算自然日
      final inDays = TimeUtils.calculateNaturalDayDifference(
          date, createTime); //now.difference(createTime);
      count = inDays + 1;
    }
    return Container(
      height: 50.w,
      alignment: Alignment.center,
      padding: EdgeInsets.only(left: 18.w, right: 18.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 1,
                  height: 2.w,
                ),
                Text(
                  "${date.isToday() ? "今天" : ""}${date.day.toString().padLeft(2, "0")}",
                  style: const TextStyle(
                      color: Color(0xFF846065),
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                      fontSize: 20),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: const Color(0xFFFEDC9A),
                      borderRadius: BorderRadius.circular(2)),
                  height: 4.w,
                )
              ],
            ),
          ),
          const SizedBox(width: 3),
          Text(
            "${date.year}年${date.month}月",
            style: const TextStyle(color: Color(0xFF846065), fontSize: 12),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Image.asset(
              assetPath("chat_date_indicator.png"),
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(width: 4),
          Row(
            children: [
              const Text(
                "领证第",
                style: TextStyle(color: Color(0xFF846065), fontSize: 12),
              ),
              Text(
                "${count}",
                style: const TextStyle(
                    color: Color(0xFF846065),
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
              const Text(
                "天",
                style: TextStyle(color: Color(0xFF846065), fontSize: 12),
              )
            ],
          ),
        ],
      ),
    );
  }
}
