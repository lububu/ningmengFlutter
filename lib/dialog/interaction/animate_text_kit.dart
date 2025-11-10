import 'package:flutter/material.dart';

class TypeWriterText extends StatefulWidget {
  final Characters text;
  final TextStyle style;
  final Duration duration;
  final VoidCallback? onCompleted;

  const TypeWriterText({
    super.key,
    required this.text,
    this.style = const TextStyle(fontSize: 14),
    this.duration = const Duration(milliseconds: 100),
    this.onCompleted,
  });

  @override
  State<TypeWriterText> createState() => TypeWriterTextState();
}

class TypeWriterTextState extends State<TypeWriterText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _currentText = "";

  @override
  void initState() {
    super.initState();
    _setupAnimation();
  }

  @override
  void didUpdateWidget(TypeWriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    startAnimation(oldWidget);
  }

  void startAnimation(TypeWriterText oldWidget) {
    if (oldWidget.text != widget.text) {
      if (widget.text.isNotEmpty) {
        _resetAnimation();
      } else {
        setState(() {
          _currentText = widget.text.toString();
        });
      }
    }
  }

  void _setupAnimation() {
    _controller = AnimationController(
      duration: widget.duration * widget.text.length,
      vsync: this,
    );

    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        final textLength = (widget.text.length * _animation.value).round();
        setState(() {
          _currentText = widget.text.getRange(0, textLength).toString();
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && widget.onCompleted != null) {
          widget.onCompleted!();
        }
      });
    startAnimation(widget);
  }

  void _resetAnimation() {
    _controller
      ..reset()
      ..stop();
    _controller.duration = widget.duration * widget.text.length;
    _controller.forward(from: 0);
  }

  void skipAnimation() {
    if (_controller.isAnimating) {
      _controller.animateTo(1.0, duration: Duration.zero);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.start,
      _currentText,
      style: widget.style,
    );
  }
}
