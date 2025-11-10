import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../app.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import '../../../event/home_refresh_event.dart';
import '../widget/TearingAnimation.dart';
import 'day_qa_main_not_logic.dart';
import 'day_qa_main_not_state.dart';

/// 问答首页-未领取
class DayQaMainNotPage extends StatelessWidget {
  DayQaMainNotPage({Key? key}) : super(key: key);

  final DayQaMainNotLogic logic = Get.put(DayQaMainNotLogic());
  final DayQaMainNotState state = Get.find<DayQaMainNotLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, result) {
          if (didPop) return;
          if (state.source.value == "remind") {
            App.eventBus.fire(GreetCloseEvent());
          }
          Get.back();
        },
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/day_qa_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              MyAppBar(
                context,
                false,
                title: 'Mika问答',
                rightType: 2,
                paddingTop: MediaQuery.of(context).padding.top,
                onLeftClick: () {
                  if (state.source.value == "remind") {
                    App.eventBus.fire(GreetCloseEvent());
                  }
                  Get.back();
                },
              ),
              TearingAnimation(onClickGet:(){
                logic.doHttpGetQuestion();
              },),
            ],
          ),
        ),
      ),
    );
  }
}
