import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/user/user_center.dart';

import '../../../../utils/utils.dart';

///情感对话弹窗
class EmotionPage extends StatefulWidget {

  // true：正向
  // false：负向
  bool isRight;

  // 标题
  String title;

  // 内容
  String str;

  // 回调
  Function back;

  EmotionPage({required this.isRight, required this.title, required this.str,required this.back, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return EmotionState();
  }
}

class EmotionState extends State<EmotionPage> {

  final allDelay = 0;
  var words = [];
  List<Widget> widgetList = [];

  @override
  void initState() {
    super.initState();

    // 分割字符串并过滤空值
    List<String> paragraphs = widget.str.split('\n\n').where((s) => s.isNotEmpty).toList();
    for (int i = 0; i < paragraphs.length; i += 2) {
      if (i + 1 < paragraphs.length) {
        words.add('${paragraphs[i]}\n${paragraphs[i + 1]}');
      } else {
        // 处理奇数段落的情况
        words.add(paragraphs[i]);
      }
    }

    widgetList.add(AnimatedTextItem(
      delay: allDelay + 0,
      child: Text(widget.title,
          style: const TextStyle(
              color: Color(0xFF7C565B),
              fontSize: 26,
              fontFamily: "jnbbhFont")),
    ),);
    for (int i = 0; i < words.length; i ++) {
      widgetList.add(
          Container(
            margin: const EdgeInsets.only(top: 28),
            child: Align(
              alignment: Alignment.topLeft,
              child: AnimatedTextItem(
                delay: allDelay + 0.4 * i,
                child: Text(words[i],
                    style: const TextStyle(
                      color: Color(0xFF988D85),
                      fontSize: 15,
                    )),
              ),
            ),
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            color: const Color(0xFFE8E8E8),
          ),
          Lottie.asset(widget.isRight ? "assets/lottie/sign_success/data.json" : "assets/lottie/sign_fail/data.json",
              fit: BoxFit.fill, animate: true, repeat: true),
          Column(
            spacing: 30,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(children: [
                Image.asset(
                  assetPath(widget.isRight ? "sign_success_content_bg.png" : "sign_fail_content_bg.png"),
                  width: 375.w,
                  height: 426.h,
                  fit: BoxFit.fill,
                ),
                Container(
                  width: 375.w,
                  height: 260.h,
                  margin: const EdgeInsets.only(left: 58, right: 58, top: 100),
                  child: widgetList.isNotEmpty ? SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: widgetList,
                    ),
                  ) : Container(),
                ),
              ]),
              Stack(alignment: Alignment.center, children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                    widget.back();
                  },
                  child: Container(
                    width: 240,
                    height: 49,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                widget.isRight ? "assets/images/sign_success_button_bg.png" : "assets/images/sign_fail_button_bg.png"))),
                    child: const Text(
                      "我知道了",
                      style: TextStyle(
                          color: Color(0xFF7C565B),
                          fontSize: 16,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ]),
            ],
          )
        ],
      ),
    );
  }
}

// 封装动画组件
class AnimatedTextItem extends StatefulWidget {
  final double delay;
  final Widget child;

  const AnimatedTextItem({required this.delay, required this.child});

  @override
  _AnimatedTextItemState createState() => _AnimatedTextItemState();
}

class _AnimatedTextItemState extends State<AnimatedTextItem>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..forward();

    _opacityAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(widget.delay, 1.0, curve: Curves.easeIn),
      ),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(widget.delay, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: SlideTransition(
            position: _offsetAnimation,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
