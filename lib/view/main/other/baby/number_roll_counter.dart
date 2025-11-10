import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';

/// 数字变化
class NumberRollCounter extends StatefulWidget {
  final int num;
  final Color textColor;
  int maxCount = 2;

  NumberRollCounter({
    super.key,
    required this.num,
    this.maxCount = 2,
    this.textColor = const Color(0xffED9CBE),
  });

  @override
  _RollingTextState createState() => _RollingTextState();
}

class _RollingTextState extends State<NumberRollCounter> {
  late List<ScrollController> scrollControllers;
  late List<List<int>> numData;

  @override
  void initState() {
    super.initState();
    _initializeData(widget.num);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setInitialPosition();
    });
  }

  @override
  void didUpdateWidget(NumberRollCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.num != widget.num) {
      _startAnimation();
    }
  }

  void _initializeData(int number) {
    numData = [];
    for (int i = 0; i < widget.maxCount; i++) {
      numData.add([0, 1, 2, 3, 4, 5, 6, 7, 8, 9]);
    }

    // 初始化控制器列表
    scrollControllers =
        List.generate(numData.length, (index) => ScrollController());

    _startAnimation(duration: 0);
  }

  List<int> splitNumber(int number) {
    return number.toString().split('').map((e) => int.parse(e)).toList();
  }

  void _setInitialPosition() {
    for (int i = 0; i < scrollControllers.length; i++) {
      final controller = scrollControllers[i];
      if (controller.hasClients) {
        final number = ((widget.num / pow(10, i)) % 10).toInt();
        controller.jumpTo(number * 30.0);
      }
    }
  }

  void _startAnimation({int duration = 500}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (int i = 0; i < scrollControllers.length; i++) {
        final controller = scrollControllers[i];
        if (controller.hasClients) {
          final number = ((widget.num / pow(10, i)) % 10).toInt();
          if (duration == 0) {
            controller.jumpTo(number * 30.0);
          } else {
            controller.animateTo(
              number * 30.0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeIn,
            );
          }
        }
      }
    });
  }

  void _disposeControllers() {
    for (var c in scrollControllers) {
      c.dispose();
    }
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(max(2, numData.length), (index) {
          return Container(
            height: 30, // 可视区域高度
            width: 20,
            margin:
                const EdgeInsets.only(top: 4, bottom: 4, left: 0.5, right: 0.5),
            child: SingleChildScrollView(
              controller: scrollControllers[index],
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                children: numData[index].map<Widget>((num) {
                  return SizedBox(
                    height: 30.0, // 单个数字高度
                    child: Center(
                      child: Text(
                        '$num',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 29,
                            height: 1,
                            fontFamily: FontFamily.jcytFont,
                            color: ColorUtil.color_845D5B),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          );
        }).reversed.toList(),
      ),
    );
  }
}
