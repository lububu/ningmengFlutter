import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'transition_logic.dart';
import 'transition_state.dart';

/// 此页面用处仅为浏览页（BrowsePage）套娃跳转过渡使用
class TransitionPage extends StatelessWidget {
  TransitionPage({Key? key}) : super(key: key);

  final TransitionLogic logic = Get.put(TransitionLogic());
  final TransitionState state = Get.find<TransitionLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
