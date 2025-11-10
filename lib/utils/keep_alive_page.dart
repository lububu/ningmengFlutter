// keep_alive_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class KeepAlivePage<T extends GetxController> extends StatefulWidget {
  const KeepAlivePage({Key? key}) : super(key: key);

  @protected
  T get logic;

  @protected
  Widget buildPage(BuildContext context);

  @override
  _KeepAlivePageState<T> createState() => _KeepAlivePageState<T>();
}

class _KeepAlivePageState<T extends GetxController> extends State<KeepAlivePage<T>>
    with AutomaticKeepAliveClientMixin {
  late T controller;

  @override
  void initState() {
    super.initState();
    controller = widget.logic;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.buildPage(context);
  }

  @override
  bool get wantKeepAlive => true;
}