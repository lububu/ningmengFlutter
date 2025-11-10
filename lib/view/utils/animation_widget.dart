import 'dart:async';

import 'package:flutter/cupertino.dart';

typedef AnimationBuilder = Widget Function(
    BuildContext context, Animation<double> animation);

class AnimationWidget extends StatefulWidget {
  AnimationWidget(this.builder,
      {Key? key,
      this.start = 0,
      this.end = 1,
      this.revers = false,
      this.controller,
      this.repeatCount = 1,
      this.duration = const Duration(milliseconds: 500)})
      : super(key: key);
  AnimationBuilder builder;
  AnimationController? controller;
  Duration duration;
  double start = 0;
  double end = 1;
  int repeatCount = 0;
  bool revers = false;

  @override
  State<AnimationWidget> createState() => _AnimationStateState();
}

class _AnimationStateState extends State<AnimationWidget>
    with SingleTickerProviderStateMixin {
  StreamSubscription? _subscription;
  late AnimationController controller;
  late Animation<double> _animation;

  @override
  void activate() {
    super.activate();
  }

  @override
  void deactivate() {
    super.deactivate();
  }

  @override
  void initState() {
    super.initState();
    controller = widget.controller ??
        AnimationController(
          vsync: this,
          duration: widget.duration,
        )
      ..repeat(reverse: widget.revers, count: widget.repeatCount);
    _animation =
        Tween<double>(begin: widget.start, end: widget.end).animate(controller);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _animation);
  }
}
