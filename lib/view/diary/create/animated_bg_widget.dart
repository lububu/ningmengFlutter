import 'dart:async';
import 'package:flutter/material.dart';

///背景图 一直从右上往左下移动的动画 widget
class AnimatedBackgroundWidget extends StatefulWidget {
  final String backgroundImage; // 外部传入的背景图
  final Duration animationDuration; // 动画时长
  final double imageWidth; // 图片宽度
  final double imageHeight; // 图片高度

  const AnimatedBackgroundWidget({
    Key? key,
    required this.backgroundImage,
    this.animationDuration = const Duration(seconds: 10),
    required this.imageWidth,
    required this.imageHeight,
  }) : super(key: key);

  @override
  _AnimatedBackgroundWidgetState createState() =>
      _AnimatedBackgroundWidgetState();
}

class _AnimatedBackgroundWidgetState extends State<AnimatedBackgroundWidget> {
  late double _offsetX1, _offsetY1;
  late double _offsetX2, _offsetY2;
  late double _offsetX3, _offsetY3;
  late double _offsetX4, _offsetY4;
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // 初始化四个方向的图片位置
    _offsetX1 = 0.0; // 上方的第一张图片
    _offsetY1 = -widget.imageHeight;

    _offsetX2 = widget.imageWidth; // 右方的第二张图片
    _offsetY2 = -widget.imageHeight;

    _offsetX3 = 0.0; // 左方的第三张图片
    _offsetY3 = 0.0;

    _offsetX4 = widget.imageWidth; // 下方的第四张图片
    _offsetY4 = 0.0;

    // 启动定时器
    _timer = Timer.periodic(const Duration(milliseconds: 10), _updateOffset);
  }

  void _updateOffset(Timer timer) {
    setState(() {
      // 每次偏移量递减，使图片逐渐向左下方移动
      _offsetX1 -= 1.0;
      _offsetY1 += 1.0;

      _offsetX2 -= 1.0;
      _offsetY2 += 1.0;

      _offsetX3 -= 1.0;
      _offsetY3 += 1.0;

      _offsetX4 -= 1.0;
      _offsetY4 += 1.0;

      // 控制背景图片无限循环
      if (_offsetX1 <= -widget.imageWidth) {
        _offsetX1 = widget.imageWidth; // 让第一张图片重新回到右上
        _offsetY1 = -widget.imageHeight;
      }

      if (_offsetX2 <= -widget.imageWidth) {
        _offsetX2 = widget.imageWidth; // 让第二张图片重新回到右上
        _offsetY2 = -widget.imageHeight;
      }

      if (_offsetX3 <= -widget.imageWidth) {
        _offsetX3 = widget.imageWidth; // 让第三张图片重新回到右上
        _offsetY3 = 0.0;
      }

      if (_offsetX4 <= -widget.imageWidth) {
        _offsetX4 = widget.imageWidth; // 让第四张图片重新回到右上
        _offsetY4 = 0.0;
      }
    });
  }

  @override
  void dispose() {
    // 停止定时器
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          // 第一张图片（上方）
          Transform.translate(
            offset: Offset(_offsetX1, _offsetY1),
            child: Image.asset(
              widget.backgroundImage,
              width: widget.imageWidth,
              height: widget.imageHeight,
              fit: BoxFit.cover,
            ),
          ),
          // 第二张图片（右方）
          Transform.translate(
            offset: Offset(_offsetX2, _offsetY2),
            child: Image.asset(
              widget.backgroundImage,
              width: widget.imageWidth,
              height: widget.imageHeight,
              fit: BoxFit.cover,
            ),
          ),
          // 第三张图片（左方）
          Transform.translate(
            offset: Offset(_offsetX3, _offsetY3),
            child: Image.asset(
              widget.backgroundImage,
              width: widget.imageWidth,
              height: widget.imageHeight,
              fit: BoxFit.cover,
            ),
          ),
          // 第四张图片（下方）
          Transform.translate(
            offset: Offset(_offsetX4, _offsetY4),
            child: Image.asset(
              widget.backgroundImage,
              width: widget.imageWidth,
              height: widget.imageHeight,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
