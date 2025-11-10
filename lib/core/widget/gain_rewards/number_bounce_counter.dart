import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constant/ColorUtil.dart';

/// 数字变化
class RollingText extends StatefulWidget {
  final int num;
  final Color textColor;

  const RollingText({
    super.key,
    required this.num,
    this.textColor = const Color(0xffED9CBE),
  });

  @override
  _RollingTextState createState() => _RollingTextState();
}

class _RollingTextState extends State<RollingText> {
  late List<ScrollController> scrollControllers;
  late List<List<int>> numData;
   var oneHeight = 20.0;
  @override
  void initState() {
    super.initState();
    oneHeight = 20.w;
    _initializeData(widget.num);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setInitialPosition();
    });
  }

  @override
  void didUpdateWidget(RollingText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.num != widget.num) {
      _disposeControllers();
      _initializeData(widget.num);
      _startAnimation();
    }
  }

  void _initializeData(int number) {
    final digits = splitNumber(number);

    // 生成数字滚动列表（0-9 + 当前数字）
    numData = digits.map((d) => [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, d]).toList();

    // 初始化控制器列表
    scrollControllers =
        List.generate(digits.length, (index) => ScrollController());

    _startAnimation();
  }

  List<int> splitNumber(int number) {
    return number.toString().split('').map((e) => int.parse(e)).toList();
  }

  void _setInitialPosition() {
    for (int i = 0; i < scrollControllers.length; i++) {
      final controller = scrollControllers[i];
      if (controller.hasClients) {
        // 强制更新位置（防止布局未完成导致的偏移）
        controller.jumpTo(numData[i].last * oneHeight);
      }
    }
  }

  void _startAnimation() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (int i = 0; i < scrollControllers.length; i++) {
        final controller = scrollControllers[i];
        if (controller.hasClients) {
          controller.animateTo(
            numData[i].last * oneHeight,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeIn,
          );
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
      height: oneHeight,
      child: Row(
        spacing: 1.w,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(numData.length, (index) {
        return Container(
          child: SingleChildScrollView(
            controller: scrollControllers[index],
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              children: numData[index].map<Widget>((num) {
                return Container(
                  alignment: Alignment.center ,
                  height: oneHeight, // 单个数字高度
                  child: Text('$num',

                      style:  TextStyle(
                          fontSize: 13.w,
                          decoration: TextDecoration.none,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700)),
                );
              }).toList(),
            ),
          ),
        );
      }),
    ),);
  }
}
