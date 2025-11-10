import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 默契问答画笔动画
class SnakeMotionWidget extends StatefulWidget {
  final Offset targetOffset;

  const SnakeMotionWidget({
    super.key,
    required this.targetOffset,
  });

  @override
  State<SnakeMotionWidget> createState() => _SnakeMotionWidgetState();
}

class _SnakeMotionWidgetState extends State<SnakeMotionWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    //创建动画控制器（持续5秒）
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2600),
      vsync: this,
    );

    // 构建蛇形路径动画
    _animation = _createSnakeAnimation().animate(_controller)
      ..addStatusListener((status) {
        /*if (status == AnimationStatus.completed) {
          _controller.reset();
          _controller.forward();
        }*/
      });

    Future.delayed(const Duration(milliseconds: 0), () {
      _controller.forward();
    });

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.75, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  // 创建分段动画序列
  TweenSequence<Offset> _createSnakeAnimation() {
    final end = widget.targetOffset;
    const segmentDuration = 0.2; // 每个阶段占时20%

    return TweenSequence([
      // 阶段1：向右下
      _buildSegment(
        start: Offset.zero,
        end: Offset(end.dx * 1.5, end.dy * 0.2),
        curve: Curves.easeInOut,
        weight: segmentDuration,
      ),
      // 阶段2：向左下
      _buildSegment(
        start: Offset(end.dx * 1.5, end.dy * 0.2),
        end: Offset(end.dx * 0.3, end.dy * 0.4),
        curve: Curves.easeInOut,
        weight: segmentDuration,
      ),
      // 阶段3：向右下
      _buildSegment(
        start: Offset(end.dx * 0.3, end.dy * 0.4),
        end: Offset(end.dx * 1.5, end.dy * 0.7),
        curve: Curves.easeInOut,
        weight: segmentDuration,
      ),
      // 阶段4：向左下
      _buildSegment(
        start: Offset(end.dx * 1.5, end.dy * 0.7),
        end: Offset(end.dx * 0.3, end.dy * 0.9),
        curve: Curves.easeInOut,
        weight: segmentDuration,
      ),
      // 阶段4：向左下
      _buildSegment(
        start: Offset(end.dx * 0.3, end.dy * 0.9),
        end: Offset(end.dx * 1.4, end.dy * 1.17),
        curve: Curves.easeInOut,
        weight: segmentDuration,
      ),

    ]);
  }

  // 构建动画段落
  TweenSequenceItem<Offset> _buildSegment({
    required Offset start,
    required Offset end,
    required Curve curve,
    required double weight,
  }) {
    return TweenSequenceItem<Offset>(
      tween: Tween(begin: start, end: end)
          .chain(CurveTween(curve: curve)),
      weight: weight,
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
      animation: _animation,
      builder: (context, child) {
        return Stack(
          children: [
            // 运动轨迹
            _buildMotionPath(),
            // 运动物体
            Positioned(
              left: _animation.value.dx,
              top: _animation.value.dy,
              child: Opacity(
                opacity: _opacityAnimation.value,
                child:  _buildMovingWidget(),
              ),
            ),
          ],
        );
      },
    );
  }

  // 构建运动物体
  Widget _buildMovingWidget() {
    /*return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
    );*/
    return Image.asset(
      'assets/images/qa_img1.png',
      width: 62.w,
      height: 102.h,
      fit: BoxFit.fill,
    );
  }

  // 绘制运动路径
  Widget _buildMotionPath() {
    return CustomPaint(
      painter: PathPainter(
        path: _getPath(),
        color: Colors.transparent,
      ),
    );
  }

  // 获取实际运动路径
  Path _getPath() {
    final path = Path();
    path.moveTo(0, 0);

    // 添加所有路径点
    final points = [
      Offset(widget.targetOffset.dx * 1.5, widget.targetOffset.dy * 0.2),
      Offset(widget.targetOffset.dx * 0.3, widget.targetOffset.dy * 0.4),
      Offset(widget.targetOffset.dx * 1.5, widget.targetOffset.dy * 0.7),
      Offset(widget.targetOffset.dx * 0.3, widget.targetOffset.dy * 0.9),
      Offset(widget.targetOffset.dx * 1.4, widget.targetOffset.dy * 1.17),
    ];

    for (var point in points) {
      path.lineTo(point.dx, point.dy);
    }

    return path;
  }
}

// 路径绘制工具
class PathPainter extends CustomPainter {
  final Path path;
  final Color color;

  PathPainter({required this.path, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}