import 'dart:async';
import 'package:flutter/cupertino.dart';

/// 文字单独出现
class TypingText extends StatefulWidget {
  final String text;
  final int interval;
  final VoidCallback? onCompleted;
  final VoidCallback? onClickCompleted;
  final TextStyle? style;

  const TypingText({
    super.key,
    required this.text,
    this.interval = 100,
    this.onCompleted,
    this.onClickCompleted,
    this.style,
  });

  @override
  TypingTextState createState() => TypingTextState();
}

class TypingTextState extends State<TypingText> {
  final _displayChars = ValueNotifier<int>(0);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    final totalChars = widget.text.characters.length; // 使用Characters处理复合字符
    _timer = Timer.periodic(
      Duration(milliseconds: widget.interval),
          (timer) {
        if (_displayChars.value < totalChars) {
          _displayChars.value++;
        } else {
          timer.cancel();
          widget.onCompleted?.call();
        }
      },
    );
  }

  void showAllImmediately() {
    _timer?.cancel();
    _displayChars.value = widget.text.characters.length;
    widget.onClickCompleted?.call();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _displayChars,
      builder: (_, count, __) {
        final displayText = widget.text.characters.take(count).toString();
        return Text(
          displayText,
          style: widget.style,
          strutStyle: StrutStyle(
            fontSize: widget.style?.fontSize,
            forceStrutHeight: true, // 固定行高
          ),
        );
      },
    );
  }
}