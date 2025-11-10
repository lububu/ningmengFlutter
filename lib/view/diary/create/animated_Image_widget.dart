import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

///选择心情后的动画 widget
class AnimatedDiaryImageWidget extends StatefulWidget {
  final String backgroundImage; // 背景图
  final String foregroundImage; // 前景图
  final double startWidth; // 初始宽度
  final double startHeight; // 初始高度
  final double endWidth; // 目标宽度
  final double endHeight; // 目标高度
  final double startTop; // 初始位置 (Y 轴)
  final double startLeft; // 初始位置 (X 轴)
  final double endTop; // 目标位置 (Y 轴)
  final double endLeft; // 目标位置 (X 轴)
  final Duration duration; // 动画时长
  final Curve curve; // 动画曲线
  final String text; // 文字
  final VoidCallback onAnimationEnd; // 动画结束回调

  const AnimatedDiaryImageWidget({
    Key? key,
    required this.backgroundImage,
    required this.foregroundImage,
    required this.startWidth,
    required this.startHeight,
    required this.endWidth,
    required this.endHeight,
    required this.startTop,
    required this.startLeft,
    required this.endTop,
    required this.endLeft,
    this.duration = const Duration(milliseconds: 600), // 默认 800ms
    this.curve = Curves.easeOutBack, // 默认平滑曲线
    required this.text,
    required this.onAnimationEnd,
  }) : super(key: key);

  @override
  _AnimatedDiaryImageWidgetState createState() =>
      _AnimatedDiaryImageWidgetState();
}

class _AnimatedDiaryImageWidgetState extends State<AnimatedDiaryImageWidget>
    with SingleTickerProviderStateMixin {
  double _opacity = 0.0; // 背景图透明度
  double _textOpacity = 0.0; // 文字透明度
  late double _width;
  late double _height;
  late double _top;
  late double _left;
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();

    _width = widget.startWidth;
    _height = widget.startHeight;
    _top = widget.startTop;
    _left = widget.startLeft;

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 使用 CurvedAnimation 让动画带有弹性
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack, // 让缩放更丝滑
    );

    // 监听动画完成
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (!_isDisposed && mounted) {
          widget.onAnimationEnd();
          Future.delayed(const Duration(milliseconds: 100), () {
            setState(() {
              _textOpacity = 1.0;
            });
          });
        }
      }
    });

    // 启动动画
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _opacity = 1.0;
      });
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 背景图 - 渐隐渐现
        AnimatedOpacity(
          duration: widget.duration,
          opacity: _opacity,
          child:
              // AnimatedBackgroundWidget(
              //   // 背景动画
              //   backgroundImage: widget.backgroundImage,
              //   imageWidth: 375.w,
              //   imageHeight: 812.h,
              // ),
              Container(
            width: 375.w,
            height: 812.h,
            child: Image.asset(
              widget.backgroundImage,
              fit: BoxFit.fill,
            ),
          ),
        ),

        // 前景图 - 位置变化 + 尺寸变化
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final progress = _controller.value;
            return Positioned(
              top: widget.startTop +
                  (widget.endTop - widget.startTop) * progress,
              left: widget.startLeft +
                  (widget.endLeft - widget.startLeft) * progress,
              child: SizedBox(
                width: widget.startWidth +
                    (widget.endWidth - widget.startWidth) * progress,
                height: widget.startHeight +
                    (widget.endHeight - widget.startHeight) * progress,
                child: Image.asset(
                  widget.foregroundImage,
                  fit: BoxFit.fill,
                ),
              ),
            );
          },
        ),

        // 渐隐渐现的文字
        Positioned(
          top: widget.endTop + widget.endHeight + 20, // 你可以调整文字的具体位置
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200), // 让文字渐显
            opacity: _textOpacity,
            child: Container(
              width: 375.w,
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: const Color(0xff7C565B), // 颜色可以调整
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _isDisposed = true;
    super.dispose();
  }
}
