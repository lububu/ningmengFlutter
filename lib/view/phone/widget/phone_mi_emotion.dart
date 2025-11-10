import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/utils/utils.dart';

import '../../main/main/sign/emotion_view.dart';
import '../logic.dart';

///mi圈情感文案
class MiEmotionWidget extends StatefulWidget {
  String title;
  String content;

  MiEmotionWidget(this.title, this.content);

  @override
  State<StatefulWidget> createState() {
    return MiEmotionState();
  }
}

class MiEmotionState extends State<MiEmotionWidget>
    with TickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());

  // late AnimationController controller;
  var alpha1 = 0.0;
  var animaStart1 = false;
  var alpha2 = 0.0;

  final allDelay = 0;
  var words = [];
  List<Widget> widgetList = [];

  @override
  void initState() {
    super.initState();
    // 分割字符串并过滤空值
    // widget.content =
    //     "友情就像双人拼图\n一个人永远凑不齐完整画面\n\n快去呼唤闺闺\n一起签订契约\n\n从指纹拓印上的那刻开始倒数\n开始倒数迎接小Mika的开始倒数开始倒32 32";

    List<String> paragraphs =
        widget.content.split('\n\n').where((s) => s.isNotEmpty).toList();

    words.addAll(paragraphs);
    // '友情就像双人拼图一个人永远凑不齐完整画面\n\n快去呼唤闺闺 \n一起签订契约\n\n从指纹拓印上的那刻开始倒数\n开始倒数迎接小Mika的开始倒数开始倒32 32'
    logic.forceInterceptBack = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimation();
    });
  }

  _startAnimation() async {
    setState(() {
      alpha1 = 1.0;
    });
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      animaStart1 = true;
    });
    await Future.delayed(const Duration(milliseconds: 2500));
    logic.forceInterceptBack = false;
    setState(() {
      alpha2 = 1.0;
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        alpha1 = 0.0;
      });
    });
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() {
      _startShowWord();
    });
  }

  _startShowWord() {
    widgetList.add(
      AnimatedTextItem(
        delay: allDelay + 0,
        child: Text(widget.title,
            style: const TextStyle(
                color: Color(0xFF7C565B),
                fontSize: 14,
                fontFamily: FontFamily.jnbbhFont)),
      ),
    );
    for (int i = 0; i < words.length; i++) {
      widgetList.add(Container(
        margin: const EdgeInsets.only(top: 12),
        child: Align(
          alignment: Alignment.topLeft,
          child: AnimatedTextItem(
            delay: allDelay + 0.4 * i,
            child: Text(words[i],
                style: const TextStyle(
                  color: Color(0xFF988D85),
                  fontSize: 12,
                )),
          ),
        ),
      ));
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Stack(
          children: [
            AnimatedOpacity(
              opacity: alpha1,
              duration: const Duration(milliseconds: 500),
              child: Container(
                alignment: Alignment.center,
                color: const Color(0xb3000000),
                margin:  EdgeInsets.all(15.w),
                child: LottieBuilder.asset(
                    animate: animaStart1,
                    repeat: false,
                    width: 249.w,
                    height: 504.w,
                    "assets/lottie/mi_chat_mail_open/data.json"),
              ),
            )
          ],
        ),
        AnimatedOpacity(
          opacity: alpha2,
          duration: const Duration(milliseconds: 300),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                margin: EdgeInsets.all(15.w),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10.w)),
              ),
              Positioned(
                  top: 15.w,
                  left: 19.w,
                  right: 20.w,
                  bottom: 72.w,
                  child: Lottie.asset("assets/lottie/sign_success/data.json",
                      fit: BoxFit.fill, animate: true, repeat: true)),
              // buildStatusBar(),
              Positioned(
                  top: 110.w,
                  left: 23.w,
                  right: 23.w,
                  child: Column(
                    spacing: 19.w,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(children: [
                        Image.asset(
                          assetPath("sign_success_content_bg.png"),
                          width: 240.w,
                          height: 273.h,
                          fit: BoxFit.fill,
                        ),
                        Container(
                          width: 240.w,
                          margin: EdgeInsets.only(
                              left: 36.w, right: 36.w, top: 62.w),
                          child: widgetList.isNotEmpty
                              ? SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: widgetList,
                                  ),
                                )
                              : Container(),
                        ),
                      ]),
                      Stack(alignment: Alignment.center, children: [
                        GestureDetector(
                          onTap: () {
                            logic.backPress();
                          },
                          child: Container(
                            width: 176.w,
                            height: 40.w,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                        "assets/images/mi_circle_input_button_bg.webp"))),
                            child: const Text(
                              "我知道了",
                              style: TextStyle(
                                  color: Color(0xFF7C565B),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ]),
                    ],
                  ))
            ],
          ),
        )
      ],
    );
  }

  Widget buildStatusBar() {
    return Positioned(
      left: 19.w,
      top: 10.w,
      right: 20.w,
      height: 58.w,
      child: Container(
        padding: EdgeInsets.only(
          top: 16.w,
        ),
        child: Stack(
          children: [
            Positioned(
                left: 6.w,
                top: 5.w,
                child: GestureDetector(
                  onTap: () {
                    logic.backPress();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                      assetPath("phone_back_icon.png"),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
