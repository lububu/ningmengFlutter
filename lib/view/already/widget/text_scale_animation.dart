import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/constant/ColorUtil.dart';

/// 一行一行放大展示的文字动画
class TextScaleAnimation extends StatefulWidget {
  final List<String> texts;
  final bool start;
  final int duration;
  final TextStyle? textStyle;

  const TextScaleAnimation({
    Key? key,
    required this.texts,
    required this.start,
    required this.duration,
    this.textStyle
  }) : super(key: key);

  @override
  State<TextScaleAnimation> createState() => _TextScaleAnimationState();
}

class _TextScaleAnimationState extends State<TextScaleAnimation>
    with TickerProviderStateMixin {
  AnimationController? _controller;
  List<Animation<double>> _animations = [];

  @override
  void initState() {
    super.initState();
    // 如果start初始为true，直接初始化动画
    if (widget.start) {
      _initAnimation();
    }
  }

  void _initAnimation() {
    // 先释放旧的controller
    _controller?.dispose();

    _controller = AnimationController(
      duration: Duration(milliseconds: widget.duration),
      vsync: this,
    )..forward();

    _animations = [];
    for (int i = 0; i < widget.texts.length; i++) {
      final delay = Duration(milliseconds: i * 600);

      final animation = TweenSequence<double>([
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.1), weight: 0.4),
        TweenSequenceItem(tween: Tween(begin: 1.1, end: 1.0), weight: 0.4),
      ]).animate(
        CurvedAnimation(
          parent: _controller!,
          curve: Interval(
            delay.inMilliseconds / 3000,
            (delay + const Duration(milliseconds: 600)).inMilliseconds / 3000,
            curve: Curves.easeInOut,
          ),
        ),
      );

      _animations.add(animation);
    }
  }

  @override
  void didUpdateWidget(TextScaleAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.start && !oldWidget.start) {
      if (_controller == null || !_controller!.isAnimating) {
        _initAnimation();
      }
    }
    else if (!widget.start && oldWidget.start) {
      _disposeAnimation();
    }
  }

  void _disposeAnimation() {
    _controller?.dispose();
    _controller = null;
    _animations = [];
  }

  @override
  void dispose() {
    _disposeAnimation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.start || _controller == null) {
      return _buildStaticText();
    }

    return AnimatedBuilder(
      animation: _controller!,
      builder: (context, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.texts.length, (index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Transform.scale(
                scale: _animations[index].value,
                child: Text(
                  widget.texts[index],
                  textAlign: TextAlign.center,
                  style: _getTextStyle(),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  /// 动画没开始之前的布局
  Widget _buildStaticText() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: widget.texts.map((text) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: _getTextStyle(),
          ),
        );
      }).toList(),
    );
  }

  TextStyle _getTextStyle() {
    return widget.textStyle ?? TextStyle(
      fontSize: 13.sp,
      color: ColorUtil.color_815C60,
      fontWeight: FontWeight.w700,
    );
  }
}