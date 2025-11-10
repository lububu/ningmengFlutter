import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/utils.dart';

import '../logic.dart';
import '../state.dart';

///手机签到页面
class PhoneCalenderWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return PhoneCalendarState();
  }
}

class PhoneCalendarState extends State<PhoneCalenderWidget>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());
  final PhoneState state = Get.find<PhoneLogic>().state;

  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("sign_in_im",
        parameters: {"week_award": logic.findFullRewardEvent()});
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // 自动循环播放
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ever(state.signCount, (count) {
      if (count == 7) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Stack(
          alignment: Alignment.topCenter,
          fit: StackFit.expand,
          children: [
            Positioned(
                left: 22.w,
                right: 21.w,
                top: 79.w,
                height: 377.w,
                child: Image.asset(
                  assetPath("phone_calendar_bg.webp"),
                  fit: BoxFit.fill,
                )),
            Positioned(
                top: 113.w,
                left: 26.w,
                right: 24.w,
                child: const Text(
                  textAlign: TextAlign.center,
                  "7日签到",
                  style: TextStyle(
                      height: 1,
                      fontSize: 18,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                )),
            Positioned(
                top: 162.w,
                left: 40.w,
                right: 40.w,
                child: Obx(() => GridView.builder(
                      itemCount: min(state.rewardList.length, 4),
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 0.5625,
                        crossAxisCount: 4,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 0,
                      ),
                      itemBuilder: (context, index) =>
                          _buildItem(context, index),
                    ))),
            Positioned(
                top: 251.w,
                left: 69.w,
                right: 69.w,
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: 3,
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 0.5625,
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 0,
                  ),
                  itemBuilder: (context, index) =>
                      _buildItem(context, index + 4),
                )),
            Positioned(
                top: 370.w,
                child: Container(
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Color(0xFFFFD58D)),
                  width: 63.w,
                  height: 63.w,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (state.signCount.value == 7 && !state.hasFull.value)
                        RotationTransition(
                          turns: _rotationController,
                          child: Image.asset(
                            assetPath("daily_sign_light.png"),
                            width: 63.w,
                            height: 63.w,
                            fit: BoxFit.fill,
                          ),
                        ),
                      CachedNetworkImage(
                        errorWidget: (context, url, error) {
                          return Image.asset(
                            assetPath("phone_store_default_furniture.webp"),
                            width: 45.w,
                            height: 45.w,
                          );
                        },
                        imageUrl:
                            state.fullReward.value?.furniture?.popImg ?? "",
                        width: 50.w,
                        height: 50.w,
                      ),
                      GestureDetector(
                        onTap: () => logic.onFullClick(),
                      )
                    ],
                  ),
                )),
            Positioned(
                left: 40.w,
                right: 40.w,
                height: 24.w,
                top: 344.w,
                child: Row(
                  spacing: 8.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.only(bottom: 4.w),
                      child: const Text(
                        "满签",
                        style: TextStyle(
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            color: Color(0xFF7C565B)),
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ///这儿是进度条，实现方式是去根据进度裁剪一张图片
                          Container(
                            color: const Color(0xFFF6F3EF),
                            margin: EdgeInsets.only(
                                left: 3.w, top: 3.w, right: 3.w, bottom: 7.5.w),
                            child: ClipPath(
                              clipper: DailySignProgressClipper(
                                  state.signCount.value / 7),
                              child: Image.asset(
                                assetPath("daily_sign_progress.png"),
                                width: double.infinity,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          Image.asset(
                            assetPath("daily_progress_mask.png"),
                            width: 100.w,
                            height: 24.w,
                            fit: BoxFit.fill,
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(bottom: 4.w),
                      child: Text(
                        "${state.signCount.value}/7",
                        style: const TextStyle(
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            color: Color(0xFF7C565B)),
                      ),
                    )
                  ],
                )),
            Positioned(
              left: 25.w,
              top: 30.w,
              child: GestureDetector(
                onTap: () {
                  state.tabSelectIndex.value = 0;
                },
                child: Container(
                  padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 6.w),
                  child: Image.asset(
                    width: 23.w,
                    height: 23.w,
                    fit: BoxFit.fill,
                    assetPath("phone_back_icon.png"),
                  ),
                ),
              ),
            ),
          ],
        ));
  }

  _buildItem(BuildContext context, int index) {
    var item = state.rewardList.elementAtOrNull(index);
    if (item == null) {
      return SizedBox(
        height: 70.w,
      );
    }
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: 80.w,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30)),
              boxShadow: [
                if (index <= state.todayIndex.value)
                  BoxShadow(
                      color: const Color(0x29000000),
                      offset: Offset(0, 1.w),
                      blurRadius: 1.w,
                      spreadRadius: 0.w)
              ],
              border: Border.all(
                  color: (index <= state.todayIndex.value)
                      ? Colors.white
                      : const Color(0xffE5E5E5),
                  width: 1.5.w),
              color: Color((index < state.todayIndex.value)
                  ? 0xFFFFD58D
                  : ((index == state.todayIndex.value)
                      ? 0xFFFFA239
                      : 0xFFFFFfff))),
        ),
        if (item?.isSign ?? false)
          Positioned(
              top: 10.w, child: Image.asset(assetPath("daily_sign_icon.png")))
        else if (index < state.todayIndex.value)
          Positioned(
              top: 8.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 34.w,
                    height: 14.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9822),
                      borderRadius: BorderRadius.circular(4.w),
                    ),
                  ),
                  Text(
                    "补签",
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 10.w,
                        height: 1,
                        fontFamily: FontFamily.jcytFont,
                        color: Colors.white),
                  ),
                ],
              ))
        else if (index == state.todayIndex.value)
          Container(
            margin: EdgeInsets.only(top: 10.w),
            child: Text(
              "今",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 10.w,
                  height: 1,
                  fontFamily: FontFamily.jcytFont,
                  color: Colors.white),
            ),
          )
        else
          Container(
            margin: EdgeInsets.only(top: 10.w),
            child: Text(
              item?.getDailyWeekString(index) ?? "",
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                  height: 1,
                  fontFamily: FontFamily.jcytFont,
                  color: Color(0x7F7D565B)),
            ),
          ),
        Container(
          ///奖励数量
          margin: EdgeInsets.only(top: 25.w),
          child: Text(
            item?.count?.toString() ?? "0",
            style: TextStyle(
                fontFamily: FontFamily.jcytFont,
                fontWeight: FontWeight.w700,
                fontSize: 10.w,
                color: Color((index < state.todayIndex.value)
                    ? 0xFF7C565B
                    : ((index == state.todayIndex.value)
                        ? 0xFFFFffff
                        : 0x7F7C565B))),
          ),
        ),
        Positioned(
            bottom: 5.w,
            child: Container(
              width: 36.w,
              alignment: Alignment.center,
              height: 36.w,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Colors.white),
              child: Opacity(
                opacity: (index <= state.todayIndex.value) ? 1 : 0.5,
                child: (item?.type == "fish")
                    ? Image.asset(
                        assetPath("fish_icon.png"),
                        width: 19.w,
                        height: 18.w,
                      )
                    : CachedNetworkImage(
                        imageUrl: item?.furniture?.img ?? "",
                        width: 30.w,
                        height: 30.w,
                        fit: BoxFit.fill,
                        errorWidget: (context, url, error) {
                          return Image.asset(
                            assetPath("phone_store_default_furniture.webp"),
                            width: 34.w,
                            height: 34.w,
                          );
                        },
                      ),
              ),
            )),
        Container(
          child: GestureDetector(
            onTap: () {
              if (index < state.todayIndex.value && !item.isSign) {
                state.showPatchDialog.value = (index);
              } else if (index == state.todayIndex.value && !item.isSign) {
                logic.onSignClick();
              }
            },
          ),
        )
      ],
    );
  }
}

class DailySignProgressClipper extends CustomClipper<Path> {
  final double progress;

  DailySignProgressClipper(this.progress);

  @override
  Path getClip(Size size) {
    final path = Path();
    final r = Radius.circular(size.height / 2);
    path.addRRect(RRect.fromLTRBAndCorners(
        0, 0, size.width * progress, size.height,
        topRight: r, topLeft: r, bottomLeft: r, bottomRight: r));
    return path;
  }

  @override
  bool shouldReclip(covariant DailySignProgressClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}
