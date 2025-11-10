import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

import '../../../../core/utils/my_toast_util.dart';

///聊天文案
class ChatWordDetail extends StatefulWidget {
  String text;

  ChatWordDetail(this.text);

  @override
  State<StatefulWidget> createState() {
    return ChatWordDetailState();
  }
}

class ChatWordDetailState extends State<ChatWordDetail> {
  double statubarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statubarHeight = MediaQuery.of(Get.context!).padding.top;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset( assetPath("gird_bg.webp"),
            fit: BoxFit.fill,
            repeat: ImageRepeat.repeat,),
          ),
          Positioned(
              left: 23.w,
              right: 23.w,
              top: 60.w,
              bottom: 40.w,
              child: Container(
                alignment: Alignment.center,
                child: SingleChildScrollView(
                  child: GestureDetector(
                    onLongPress: () {
                      ///复制到剪贴板
                      Clipboard.setData(ClipboardData(text: widget.text));
                      MyToastUtil.showFormalToast("复制成功");
                    },
                    child: Text(widget.text,
                        style: TextStyle(
                            color: const Color(0xff6C6058), fontSize: 16.sp)),
                  ),
                ),
              )),
          Positioned(
              left: 0,
              top: 0,
              child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Container(
              margin: EdgeInsets.only(top: statubarHeight + 10.w, left: 10.w),
              padding: EdgeInsets.all(6.w),
              child: Image.asset(
                  assetPath("appbar_back.png")),
            ),
          )),
        ],
      ),
    );
  }
}
