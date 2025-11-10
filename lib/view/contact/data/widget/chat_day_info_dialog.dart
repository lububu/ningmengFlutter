import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/timeUtils.dart';
import 'package:mika/utils/utils.dart';

import '../../../../user/user_center.dart';

//每日消息
class ChatDayInfoDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ChatDayInfoState();
  }
}

class ChatDayInfoState extends State<ChatDayInfoDialog> {
  String bg = "chat_info_bg1.webp";
  final bgImgs = [
    "chat_info_bg1.webp",
    "chat_info_bg2.webp",
    "chat_info_bg3.webp",
    "chat_info_bg4.webp",
    "chat_info_bg5.webp"
  ];
  final descWords = [
    "再不发消息ta要把你当失踪人口了!",
    "今日份哔哔茶话会，快开聊吧！",
    "烦心事退散，哔哔启动！",
    "八卦配瓜子，尽情跟ta哔哔吧~",
    "启动！进入专属哔哔模式！",
    "快！耳朵凑过来，开哔！",
    "今天又想跟ta聊什么呢，速去哔哔！",
    "哔哔频道今日放送的节目是？",
    "哔——秘密通话通道开启！",
    "想ta了吗？想了就去找ta哔哔吧",
    "哔哔空间24h营业，欢迎随时光临",
    "大事小事烦心事，点开哔哔告诉ta",
    "叮咚~是时候打开哔哔跟ta聊天了！",
    "月亮不睡哔哔不睡，开聊！",
    "小话匣子已待机，还不快去跟ta哔哔",
    "求投喂，今天份的哔哔在哪里？",
    "哔哔！速来！",
    "gogogo去哔哔吧~",
    "你哔哔ta哔哔，想聊天就去~",
    "快去！分享欲爆炸就找ta哔"
  ];
  String descWord = "再不发消息ta要把你当失踪人口了!";
  String day = "0";
  String date = "";
  int signDayCount = 1;
  double statusBarHeight = 0;

  @override
  void initState() {
    super.initState();
    UserManager userCenter = Get.find<UserManager>();

    final bindTime = userCenter.user?.mika?.start_time;
    var count = 1;
    if (bindTime?.isNotEmpty == true) {
      final createTime = DateTime.parse(bindTime!);
      // final now = DateTime.now();
      //计算自然日
      final inDays = TimeUtils.calculateNaturalDayDifference(
          DateTime.now(), createTime); //now.difference(createTime);
      count = inDays + 1;
    }
    setState(() {
      bg = bgImgs.random();
      descWord = descWords.random();
      final today = DateTime.now();
      day = today.day.toString();
      date = "${today.year}年${today.month}月";
      signDayCount = count;
      statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(fit: BoxFit.fill, assetPath(bg)),
          ),
          Positioned(
            top: 4.w + MediaQuery.of(Get.context!).padding.top,
            left: 10.w,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                padding: EdgeInsets.all(5.w),
                child: Image.asset(
                    width: 26.w,
                    height: 26.w,
                    fit: BoxFit.fill,
                    assetPath("poison_back.webp")),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 46.w, right: 46.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  height: 90.w + statusBarHeight,
                ),
                Row(
                  spacing: 7.w,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(day,
                        style: TextStyle(
                            fontSize: 38.sp,
                            color: ColorUtil.color_846065,
                            height: 0,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont)),
                    Text(date,
                        style: TextStyle(
                          fontSize: 22.sp,
                          color: ColorUtil.color_846065,
                          height: 1.2,
                        ))
                  ],
                ),
                SizedBox(
                  height: 40.w,
                ),
                Row(
                  children: [
                    Text("今天",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_846065,
                            height: 0,
                            fontFamily: FontFamily.jcytFont)),
                    Image.asset(
                        width: 18.w,
                        height: 14.w,
                        fit: BoxFit.fill,
                        assetPath("chat_day_info_hart_icon.webp"))
                  ],
                ),
                SizedBox(
                  height: 10.w,
                ),
                Row(
                  spacing: 4.w,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("是我们签订契约的第",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_846065,
                            height: 1.2,
                            fontFamily: FontFamily.jcytFont)),
                    Text("$signDayCount",
                        style: TextStyle(
                            fontSize: 27.sp,
                            color: const Color(0xffFD9994),
                            height: 0,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont)),
                    Text("天",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_846065,
                            height: 1.2,
                            fontFamily: FontFamily.jcytFont)),
                  ],
                ),
                SizedBox(
                  height: 60.w,
                ),
                Text(descWord,
                    style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_846065,
                        height: 0,
                        fontFamily: FontFamily.jcytFont)),
                Spacer(),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                        width: 109.w,
                        height: 109.w,
                        fit: BoxFit.fill,
                        assetPath("chat_day_info_button.webp")),
                  ),
                ),
                SizedBox(
                  height: 20.w,
                ),
                Center(
                  child: Text("又是可以去找Ta哔哔的一天～",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_846065,
                          height: 0,
                          fontFamily: FontFamily.jcytFont)),
                ),
                SizedBox(
                  height: 230.w,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
