import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/utils/utils.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

//聊天操作弹窗
class HandleWidget extends StatefulWidget {
  final RCIMIWMessage message;
  final Function(String action) clickCallback;

  const HandleWidget(this.message, this.clickCallback, {super.key});

  @override
  State<StatefulWidget> createState() {
    return HandleState();
  }
}

class HandleState extends State<HandleWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final canShowCopy = widget.message is RCIMIWTextMessage;
    final inRecallTime = (DateTime.now().millisecondsSinceEpoch -
            (widget.message.sentTime ?? 0)) <
        Duration(minutes: 2).inMilliseconds;
    final canRecall =
        widget.message.direction == RCIMIWMessageDirection.send && inRecallTime;
    return Container(
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.only(bottom: 46.w),
      child: Column(
        spacing: 14.w,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (canShowCopy)
            _buildButton("复制", () {
              widget.clickCallback.call("copy");
            }),
          _buildButton("删除", () {
            widget.clickCallback.call("delete");
          }),
          if (canRecall)
            _buildButton("撤回", () {
              widget.clickCallback.call("revoke");
            }),
          _buildButton("引用", () {
            widget.clickCallback.call("quote");
          }),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              margin: EdgeInsets.only(top: 6.w),
              padding: EdgeInsets.all(10.w),
              child: Image.asset(
                width: 35.w,
                height: 35.w,
                assetPath("login_dialog_one_close.webp"),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildButton(String word, Function() click) {
    return GestureDetector(
      onTap: () => click.call(),
      child: Container(
        height: 70.w,
        width: 301.w,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                    "assets/images/contact_action_button_white.webp"))),
        child: Text(
          word,
          style: const TextStyle(
              fontSize: 16,
              decoration: TextDecoration.none,
              color: ColorUtil.color_7C565B,
              fontFamily: FontFamily.jcytFont,
              fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
