import 'package:flutter/cupertino.dart';

class NoSwipeCupertinoPageRoute<T> extends CupertinoPageRoute<T> {
  NoSwipeCupertinoPageRoute({required super.builder});

  @override
  bool get popGestureEnabled => false; // 禁用右滑返回
}