//摇摆的动画封装
import 'package:flutter/cupertino.dart';

class SwingWrapper extends StatefulWidget {
  final Widget child;
  final Function onTap;

  const SwingWrapper({Key? key, required this.child, required this.onTap})
      : super(key: key);

  @override
  State<SwingWrapper> createState() => _SwingWrapperState(onTap: onTap);
}

class _SwingWrapperState extends State<SwingWrapper>
    with SingleTickerProviderStateMixin {
  final Function onTap;
  _SwingWrapperState({required this.onTap});

  late AnimationController _controller;
  late Animation<double> _animation;

  bool _isSwinging = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // 使用正负角度组成的“钟摆”动画
    _animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.12), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 0.12, end: -0.12), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -0.12, end: 0.08), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 0.08, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
  }

  void _startSwing() {
    if (_isSwinging) return;

    _isSwinging = true;
    _controller.forward(from: 0).whenComplete(() {
      _isSwinging = false;
    });
    onTap();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _startSwing,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _animation.value,
            origin: const Offset(0, -60), // 控制锚点在上方
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}