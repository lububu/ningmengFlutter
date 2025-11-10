import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../main.dart';
import '../../utils/utils.dart';

///鱼干数量控件
class FishWidget extends StatefulWidget {
  FishWidget({Key? key}) : super(key: key);

  @override
  _FishWidgetState createState() => _FishWidgetState();
}

class _FishWidgetState extends State<FishWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          padding: EdgeInsets.only(left: 9.w),
          child: Container(
            alignment: Alignment.center,
            height: 30.w,
            decoration: BoxDecoration(
                color: const Color(0xFFFFFBF5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF7C565B), width: 2)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 35.w,
                ),
                Obx(() => RollingText(
                      num: globalStoreData.fishCount.value,
                    )),
                SizedBox(
                  width: 6.w,
                ),
                Image.asset(
                  assetPath("phone_add_fish.png"),
                ),
                SizedBox(
                  width: 6.w,
                ),
              ],
            ),
          ),
        ),
        Container(
            width: 40.w,
            height: 40.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF7C565B), width: 2),
                shape: BoxShape.circle,
                color: Colors.white),
            child: Image.asset(
                width: 20.w,
                height: 20.w,
                assetPath("fish_icon.png"),
                fit: BoxFit.fill)),
      ],
    );
  }
}

///钻石数量控件
class DiamondWidget extends StatefulWidget {
  DiamondWidget({Key? key}) : super(key: key);

  @override
  _DiamondWidgetState createState() => _DiamondWidgetState();
}

class _DiamondWidgetState extends State<DiamondWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          padding: EdgeInsets.only(left: 9.w),
          child: Container(
            alignment: Alignment.center,
            height: 30.w,
            decoration: BoxDecoration(
                color: const Color(0xFFFFFBF5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF7C565B), width: 2)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 35.w,
                ),
                Obx(() => RollingText(
                  num: globalStoreData.mProperty.value?.stones ?? 0,
                )),
                SizedBox(
                  width: 6.w,
                ),
                Image.asset(
                  assetPath("phone_add_fish.png"),
                ),
                SizedBox(
                  width: 6.w,
                ),
              ],
            ),
          ),
        ),
        Container(
            width: 40.w,
            height: 40.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF7C565B), width: 2),
                shape: BoxShape.circle,
                color: Colors.white),
            child: Image.asset(
                width: 20.w,
                height: 20.w,
                assetPath("icon_diamond.webp"),
                fit: BoxFit.fill)),
      ],
    );

  }
}
