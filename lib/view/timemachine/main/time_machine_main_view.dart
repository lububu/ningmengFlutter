import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../core/widget/appbar/my_appbar.dart';
import '../../../route/Routes.dart';
import 'time_machine_main_logic.dart';
import 'time_machine_main_state.dart';

class TimeMachineMainPage extends StatelessWidget {
  TimeMachineMainPage({Key? key}) : super(key: key);

  final TimeMachineMainLogic logic = Get.put(TimeMachineMainLogic());
  final TimeMachineMainState state = Get.find<TimeMachineMainLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Lottie.asset(
              "assets/lottie/time/data.json",
              fit: BoxFit.cover, // 确保覆盖整个区域
              repeat: true,
              reverse: true,
            ),
          ),
          Column(
            children: [
              MyAppBar(
                context,
                false,
                title: '时光机',
                rightType: 2,
                paddingTop: MediaQuery.of(context).padding.top,
              ),
              Container(
                width: 340.w,
                height: 350.h,
                margin: const EdgeInsets.only(top: 100),
                padding: const EdgeInsets.only(top: 180, left: 46, right: 46),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/time_img1.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '在过去的时光中，小mika孤独的长大，孤独的经历经历了一个又一个足迹...',
                      style: TextStyle(
                          color: ColorUtil.color_7C565B,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Text(
                      '错过它的成长历程的你，是否要去看看它的足迹？',
                      style: TextStyle(
                          color: ColorUtil.color_7C565B,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700),
                    )
                  ],
                ),
              ),
              GestureDetector(
                child: Container(
                  width: 276.w,
                  height: 54.h,
                  margin: const EdgeInsets.only(top: 40),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/time_img2.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Text(
                    '去看看',
                    style: TextStyle(
                        color: ColorUtil.color_7C565B,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                onTap: () {
                  Get.offNamed(Routes.timeMachineHome);
                },
              )
            ],
          )
        ],
      ),
    );
  }
}