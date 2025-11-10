import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/user/user_center.dart';

import '../../../../utils/utils.dart';

///签约失败弹窗
class SignFailPage extends StatefulWidget {
  SignFailPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return SignFailState();
  }
}

class SignFailState extends State<SignFailPage> {
  final allDelay = 0;
  var words = [];

  @override
  void initState() {
    super.initState();
    final userCenter = Get.find<UserManager>();
    final meIsSign = userCenter.user?.hatch?.sign_codes
            ?.contains(userCenter.user?.code ?? "") ??
        false;
    final otherIsSign = userCenter.user?.hatch?.sign_codes
            ?.contains(userCenter.user?.other_user?.code ?? "") ??
        false;
    if (!meIsSign && !otherIsSign) {
      words = [
        "咦？进度怎么停滞不前\n友情WiFi要两人同时链接才能满格哦",
        "快叫上你的闺闺\n两人一起签订契约",
        "将你们同频的信号发送\n揭开小Mika的神秘面纱"
      ];
    } else if (!meIsSign) {
      words = [
        "单桨划船总会原地打转\n友情需要两人一起用力",
        "快跟上闺闺脚步\n签订下专属契约",
        "双桨化为珍贵的承诺\n召唤出你们的小Mika吧"
      ];
    } else {
      words = [
        "友情就像一副双人拼图\n独自一人永远凑不齐完整画面",
        "快去呼唤闺闺\n一起签订下你们的契约",
        "从指纹拓印上的那刻开始倒数\n迎接小Mika的到来~",
      ];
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
            color: Color(0xFFE8E8E8),
          ),
          Lottie.asset("assets/lottie/sign_fail/data.json",
              fit: BoxFit.fill, animate: true, repeat: true),
          Column(
            spacing: 30,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(children: [
                Image.asset(
                  assetPath("sign_fail_content_bg.png"),
                  width: 375,
                  height: 426,
                  fit: BoxFit.fill,
                ),
                Positioned(
                    top: 101,
                    left: 58,
                    right: 58,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ///给下面的文字做一个依次显示的动画
                        AnimatedTextItem(
                          delay: allDelay + 0,
                          child: const Text("签约失败",
                              style: TextStyle(
                                  color: Color(0xFF7C565B),
                                  fontSize: 26,
                                  fontFamily: "jnbbhFont")),
                        ),

                        const SizedBox(
                          height: 22,
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: AnimatedTextItem(
                            delay: allDelay + 0.4,
                            child: Text(words[0],
                                style: const TextStyle(
                                  color: Color(0xFF988D85),
                                  fontSize: 15,
                                )),
                          ),
                        ),

                        const SizedBox(
                          height: 23,
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: AnimatedTextItem(
                            delay: allDelay + 0.6,
                            child: Text(words[1],
                                style: const TextStyle(
                                  color: Color(0xFF988D85),
                                  fontSize: 15,
                                )),
                          ),
                        ),

                        const SizedBox(
                          height: 23,
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: AnimatedTextItem(
                            delay: allDelay + 0.8,
                            child: Text(words[2],
                                style: const TextStyle(
                                  color: Color(0xFF988D85),
                                  fontSize: 15,
                                )),
                          ),
                        )
                      ],
                    ))
              ]),
              Stack(alignment: Alignment.center, children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: 240,
                    height: 49,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                                "assets/images/sign_fail_button_bg.png"))),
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
      duration: const Duration(milliseconds: 2000),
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
