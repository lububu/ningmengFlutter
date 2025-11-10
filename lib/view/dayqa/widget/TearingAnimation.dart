import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';

/// 撕纸动画-首次进入问答
class TearingAnimation extends StatefulWidget {

  final Function() onClickGet;

  const TearingAnimation({super.key, required this.onClickGet});

  @override
  State<TearingAnimation> createState() => _TearingAnimationState();
}

class _TearingAnimationState extends State<TearingAnimation>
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
        widget.onClickGet();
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
                top: 228,
                child: Opacity(
                  opacity: _opacityAnim.value,
                  child: Transform.rotate(
                    angle: _rotationAnim.value,
                    alignment: Alignment.topLeft,
                    child: Container(
                      width: 316.w,
                      height: 310.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/day_main_not_img2.png'),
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
        height: 634.h,
        margin: const EdgeInsets.only(top: 24),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/day_main_not_img1.png'),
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
