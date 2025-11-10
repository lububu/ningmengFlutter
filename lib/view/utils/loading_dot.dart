import 'dart:math';

import 'package:flutter/material.dart';

class LoadingWaveDots extends StatefulWidget {
  final Color color;
  final double baseSize;
  final Duration animationDuration;
  int count =4;
  final double space;

   LoadingWaveDots({
    this.color = Colors.yellow,
    this.baseSize = 8.0,
    this.animationDuration = const Duration(milliseconds: 1000),
    this.space = 4,
    this.count = 4,
  });

  @override
  _LoadingWaveDotsState createState() => _LoadingWaveDotsState();
}

class _LoadingWaveDotsState extends State<LoadingWaveDots>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildDot(int index) {
    final double start = index * 0.2;
    final double end = (start + 0.4).clamp(0.0, 1.0);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double animationValue = CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeInOut),
        ).value;

        final double scale = 1.0 + 0.5 * sin(animationValue * pi);
        final alpha = (scale - 0.5);
        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: alpha,
            child: Container(
              width: widget.baseSize,
              height: widget.baseSize,
              decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: widget.space,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.count, (index) => _buildDot(index)),
    );
  }
}
