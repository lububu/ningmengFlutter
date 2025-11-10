import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../answer/day_qa_answer_view.dart';
import '../mainy/day_qa_main_have_logic.dart';

/// 撕纸动画-领取新问答
class TearingAnimationToHave extends StatefulWidget {
  const TearingAnimationToHave({super.key});

  @override
  State<TearingAnimationToHave> createState() => _TearingAnimationToHaveState();
}

class _TearingAnimationToHaveState extends State<TearingAnimationToHave>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnim;
  late Animation<double> _opacityAnim;
  bool _showTornPiece = false;

  @override
  void initState() {
    super.initState();

    // 动画控制器配置（1.5秒单次播放）
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,

    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _showTornPiece = false);
        doHttpGetQuestion();
      }
    });

    // 旋转动画（0°到15°）
    _rotationAnim = Tween<double>(begin: 0, end: 15 * pi / 180).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    // 透明度动画（1到0）
    _opacityAnim = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  /// 开始动画
  void _startAnimation() {
    setState(() => _showTornPiece = true);
    _controller.forward(from: 0);
  }

  /// 领取今日问答
  doHttpGetQuestion() {
    Api.post((client) {
      return client.getQuestion();
    }).then((result) async {
      doHttpToDayQuestionsList();
    }).catchError((e) {
      if (e is RequestFailException) {
        if(e.msg != "还不能领取新的问答"){
          MyToastUtil.showFormalToast(e.msg);
        }
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取今日问答列表
  doHttpToDayQuestionsList() {
    Api.post((client) {
      return client.getListQuestions(1, 1);
    }).then((result) async {
      var id = result?.questions?[0].question?.id.toString() ?? "";
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_DAT_RECEIVE);
      if (Platform.isIOS) {
        Get.back();
        Get.to(() => DayQaAnswerPage(),
            transition: Transition.rightToLeft,
            popGesture: false, // 直接禁用
            duration: const Duration(milliseconds: 250),
            arguments: {
              "dayStr": "day1",
              "questionId": id,
              "isFromDayQaMainNotPage": "not"
            })?.then((value){
          Get.find<DayQaMainHaveLogic>().doHttpToDayQuestionsList();
        });
        return;
      }
      Get.toNamed(Routes.dayQaAnswer, arguments: {
        "dayStr": "day1",
        "questionId": id,
      })?.then((value){
        Get.find<DayQaMainHaveLogic>().doHttpToDayQuestionsList();
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        /// 底部完整部分
        _buildPaperSheet(),

        /// 被撕下的部分
        if (_showTornPiece)
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Positioned(
                top: 100,
                child: Opacity(
                  opacity: _opacityAnim.value,
                  child: Transform.rotate(
                    angle: _rotationAnim.value,
                    alignment: Alignment.topLeft,
                    child: Container(
                      width: 310.w,
                      height: 154.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/day_hava_img31.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  /// 构建底部样式
  Widget _buildPaperSheet() {
    return GestureDetector(
      child: Container(
        width: 346.w,
        height: 244.h,
        margin: const EdgeInsets.only(top: 30, left: 14, right: 14),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/day_hava_img3.png'),
            fit: BoxFit.fill,
          ),
        ),
      ),
      onTap: (){
        _startAnimation();
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
