import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mika/view/drip/widget/ring_painter.dart';

class AdaptiveRingPage extends StatefulWidget {
  const AdaptiveRingPage({super.key});

  @override
  _AdaptiveRingPageState createState() => _AdaptiveRingPageState();
}

class _AdaptiveRingPageState extends State<AdaptiveRingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final int itemCount = 8;
  bool _isExpanded = false;
  bool _animationsInitialized = false;

  // 常量设置
  static const double ringWidth = 80.0;
  static const double containerSize = 38.0;
  static const double horizontalPadding = 6.0;
  late double ringRadius;

  // 动画列表
  late List<Animation<Offset>> _positionAnimations;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // 初始化动画列表，避免空值
    _positionAnimations = List.generate(
        itemCount, (index) => AlwaysStoppedAnimation(Offset.zero));
    _scaleAnimations = List.generate(
        itemCount, (index) => AlwaysStoppedAnimation(index == 0 ? 1.0 : 0.0));
    _opacityAnimations = List.generate(
        itemCount, (index) => AlwaysStoppedAnimation(index == 0 ? 1.0 : 0.0));
  }

  // 动态计算圆环半径
  void _calculateRingRadius(Size screenSize) {
    // 最大可用宽度（减去左右间距）
    double maxWidth = screenSize.width - (horizontalPadding * 2);

    // 圆环的直径必须满足：直径 = 2 * ringRadius + ringWidth <= maxWidth
    // 因此，ringRadius <= (maxWidth - ringWidth) / 2
    double maxRadius = (maxWidth - ringWidth) / 2;

    // 设置合理的半径范围
    ringRadius = min(maxRadius, 230.0);
    ringRadius = ringRadius.clamp(150.0, 230.0);

    print("计算出的圆环半径：$ringRadius"); // 用于调试
  }

  // 初始化动画
  void _initAnimations() {
    for (int i = 0; i < itemCount; i++) {
      // 位置动画
      _positionAnimations[i] = Tween<Offset>(
        begin: Offset.zero,
        end: _calculatePosition(i),
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            i * 0.1,
            min(1.0, 0.5 + i * 0.1),
            curve: Curves.easeOutCirc,
          ),
        ),
      );

      // 缩放动画
      _scaleAnimations[i] = Tween<double>(
        begin: (i == 0) ? 1.0 : 0.0,
        end: 1.0,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            i * 0.1,
            min(1.0, 0.5 + i * 0.05),
            curve: Curves.easeOut,
          ),
        ),
      );

      // 透明度动画
      _opacityAnimations[i] = Tween<double>(
        begin: (i == 0) ? 1.0 : 0.0,
        end: 1.0,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            i * 0.1,
            min(1.0, 0.5 + i * 0.1),
            curve: Curves.easeIn,
          ),
        ),
      );
    }

    _animationsInitialized = true;
  }

  // 计算容器位置 - 确保精确度
  Offset _calculatePosition(int index) {
    // 角度范围：从3点钟(0弧度)逆时针旋转180度(-π弧度)到9点钟
    const double startAngle = 0.0; // 3点钟方向
    const double arcAngle = -pi;   // 逆时针180度

    // 均分角度
    double angle = startAngle + arcAngle * index / (itemCount - 1);

    // 计算位置 - 使用确切半径
    return Offset(
      ringRadius * cos(angle),
      ringRadius * sin(angle),
    );
  }

  // 切换展开/收起状态
  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 获取屏幕尺寸
    final screenSize = MediaQuery.of(context).size;

    // 首次构建时初始化动画
    if (!_animationsInitialized) {
      _calculateRingRadius(screenSize);
      _initAnimations();
    }

    // 计算圆环尺寸
    final double ringDiameter = 2 * ringRadius + ringWidth;

    return Container(
      width: ringDiameter,
      height: ringDiameter,
      margin: const EdgeInsets.only(top: 20),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 圆环背景 - 使用精确尺寸
          CustomPaint(
            size: Size(ringDiameter, ringDiameter),
            painter: RingPainter(
              ringWidth: ringWidth,
              ringRadius: ringRadius,
            ),
          ),

          // 所有容器 - 使用Transform确保精确位置
          ...List.generate(itemCount, (index) {
            if (index == 0) {
              // 中间按钮始终居中
              return _buildContainer(0);
            }

            return AnimatedBuilder(
              animation: Listenable.merge([
                _positionAnimations[index],
                _scaleAnimations[index],
                _opacityAnimations[index],
              ]),
              builder: (context, child) {
                return Transform.translate(
                  offset: _positionAnimations[index].value,
                  child: Transform.scale(
                    scale: _scaleAnimations[index].value,
                    child: Opacity(
                      opacity: _opacityAnimations[index].value,
                      child: _buildContainer(index),
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }

  // 构建单个容器
  Widget _buildContainer(int index) {
    return GestureDetector(
      onTap: index == 0 ? _toggleExpand : null,
      child: Container(
        width: containerSize,
        height: containerSize,
        decoration: BoxDecoration(
          color: index == 0
              ? Colors.blue
              : Colors.primaries[index % Colors.primaries.length],
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Center(
          child: index == 0
              ? Icon(
            _isExpanded ? Icons.close : Icons.add,
            color: Colors.white,
            size: 24,
          )
              : Text(
            '$index',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}