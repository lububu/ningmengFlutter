import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/view/phone/widget/phone_mi_circle.dart';
import 'package:mika/view/phone/widget/phone_round_page.dart';
import 'package:mika/view/utils/global_utils.dart';

import '../../../utils/Analytics.dart';
import '../../../utils/utils.dart';
import '../logic.dart';

class PhoneMainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return PhoneMainPageState();
  }
}

class PhoneMainPageState extends State<PhoneMainPage>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.find<PhoneLogic>();

  var noOffLineWord = "";

  @override
  void initState() {
    super.initState();
    final word = [
      "生活不易，mika卖艺",
      "为了妈咪们，mika被迫营业",
      "mika打工，补贴家用",
      "妈咪们穷光蛋，mika卖萌求打赏",
      "mika卖艺，养活懒妈",
      "家徒四壁，mika在线乞讨",
      "mika搬砖，妈咪躺平"
    ].random();
    setState(() {
      noOffLineWord = word;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Stack(
          alignment: Alignment.topCenter,
          fit: StackFit.expand,
          children: [
            Positioned(
                left: 31.w,
                right: 29.w,
                top: 35.w,
                height: 256.w,
                child: Stack(fit: StackFit.expand, children: [
                  Image.asset(
                    assetPath("phone_main_img1.png"),
                    fit: BoxFit.fill,
                  ),
                  _buildOfflineStatus(),
                ])),
            Positioned(
                left: 30.w,
                bottom: 88.w,
                child: GestureDetector(
                  onTap: () {
                    logic.state.tabSelectIndex.value = 1;
                    logic.loadData();
                    globalStoreData.redPoint.hasNewFurniture.value = false;
                  },
                  child: Image.asset(
                    width: 103.w,
                    height: 193.w,
                    assetPath("phone_main_tab1.webp"),
                    fit: BoxFit.fill,
                  ),
                )),
            Positioned(
                right: 23.w,
                bottom: 220.w,
                child: GestureDetector(
                    onTap: () {
                      if (fastClick()) {
                        return;
                      }
                      logic.onSignPageSelected();
                    },
                    child: Image.asset(
                      width: 127.w,
                      height: 60.w,
                      assetPath("phone_main_tab2.webp"),
                      fit: BoxFit.fill,
                    ))),
            Positioned(
                right: 26.w,
                bottom: 155.w,
                child: GestureDetector(
                    onTap: () {
                      if (fastClick()) {
                        return;
                      }

                      ssReportSSEEvent("phone_ck", parameters: {"name": "mi圈"});
                      if ((logic.userManager.user?.fullLevel ?? 0) < 1) {
                        MyToastUtil.showFormalToast("mika要再长大一点点才会玩手机呦");
                        return;
                      }

                      logic.putPage(MiCircleWidget());
                    },
                    child: Image.asset(
                      width: 127.w,
                      height: 60.w,
                      assetPath("phone_main_tab3.webp"),
                      fit: BoxFit.fill,
                    ))),
            if (!globalStoreData.redPoint.hasNewMiCircleFinish.value)
              Positioned(
                  right: 27.w,
                  bottom: 200.w,
                  child: Image.asset(
                    width: 23.w,
                    height: 23.w,
                    assetPath("phone_main_sign_indicator.webp"),
                    fit: BoxFit.fill,
                  )),
            Positioned(
                right: 86.w,
                bottom: 91.w,
                child: GestureDetector(
                    onTap: () {
                      ///女巫毒药
                      logic.startPoison();
                    },
                    child: Image.asset(
                      width: 57.w,
                      height: 61.w,
                      assetPath("phone_main_tab4.webp"),
                      fit: BoxFit.fill,
                    ))),
            Positioned(
                right: 26.w,
                bottom: 91.w,
                child: GestureDetector(
                    onTap: () {
                      ///转盘冒险
                      if (fastClick()) {
                        return;
                      }
                      ssReportSSEEvent("phone_ck", parameters: {"name": "转盘"});
                      logic.putPage(PhoneRoundWidget());
                    },
                    child: Image.asset(
                      width: 57.w,
                      height: 61.w,
                      assetPath("phone_main_tab5.webp"),
                      fit: BoxFit.fill,
                    ))),
            if (globalStoreData.redPoint.hasNewFurniture.value)
              Positioned(
                  left: 18.w,
                  bottom: 248.w,
                  child: Image.asset(
                    width: 78.w,
                    height: 51.w,
                    assetPath("phone_main_new_furniture.webp"),
                    fit: BoxFit.fill,
                  )),
            if (globalStoreData.redPoint.todayIsNotSign.value)
              Positioned(
                  right: 27.w,
                  bottom: 263.w,
                  child: Image.asset(
                    width: 23.w,
                    height: 23.w,
                    assetPath("phone_main_sign_indicator.webp"),
                    fit: BoxFit.fill,
                  )),
          ],
        ));
  }

  ///离线收益
  _buildOfflineStatus() {
    return Obx(() => (globalStoreData.offlineResult.value != null)
        ? _buildOfflineAward()
        : _noOfflineAward());
  }

  ///离线奖励收益
  _buildOfflineAward() {
    final reward = globalStoreData.offlineResult.value;
    final totalCount = globalStoreData.offlineResult.value?.maxFish ?? 40;
    final progress =
        min(1.0, (reward?.award?.count ?? 0.0) / (totalCount.toDouble()));
    //时长秒
    final time = reward?.accrueTime ?? 0;

    ///格式化为时分秒，保留两位
    final timeString =
        "${(time / 3600).toInt().toString().padLeft(2, "0")}:${((time / 60) % 60).toInt().toString().padLeft(2, "0")}:${(time % 60).toInt().toString().padLeft(2, "0")}";
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
            top: 15.w,
            child: Obx(() => Text(logic.state.liveName.value,
                style: TextStyle(
                    shadows: const [
                      Shadow(
                          offset: Offset(0, 1),
                          color: Color(0x29000000),
                          blurRadius: 1.0)
                    ],
                    fontSize: 18.sp,
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)))),
        Positioned(
            top: 43.w,
            child: SizedBox(
              width: 84.w,
              height: 91.w,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Positioned(
                      top: 0.w,
                      child: Image.asset(
                          width: 84.w,
                          height: 84.w,
                          fit: BoxFit.fill,
                          assetPath("phone_main_head_yellow.png"))),
                  Container(
                    width: 48.w,
                    height: 22.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: const Color(0xffF8CC84),
                        borderRadius: BorderRadius.circular(22.w)),
                    child: Text("已下播",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  )
                ],
              ),
            )),
        SizedBox(
          height: 9.w,
        ),
        Positioned(
            right: 3.w,
            left: 3.w,
            bottom: 83.w,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 2,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                    child: Column(
                  spacing: 5.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("离线直播时长",
                        style: TextStyle(
                            height: 1,
                            fontSize: 10.sp,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    Text(timeString,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 11.sp,
                            fontFamily: FontFamily.jcytFont,
                            color: Colors.white))
                  ],
                )),
                Container(
                  height: 27.w,
                  width: 1.w,
                  color: Colors.white,
                ),
                Expanded(
                    child: Column(
                  spacing: 5.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("本场直播打赏",
                        style: TextStyle(
                            fontSize: 10.sp,
                            height: 1,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    Row(
                      spacing: 2.w,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Image.asset(
                            width: 15.w,
                            height: 15.w,
                            fit: BoxFit.fill,
                            assetPath("fish_icon.png")),
                        Text("${reward?.award?.count ?? 0}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 11.sp,
                                fontFamily: FontFamily.jcytFont,
                                color: Colors.white))
                      ],
                    )
                  ],
                )),
                if (globalStoreData.mProperty.value?.isVip() == true)
                  Container(
                    height: 27.w,
                    width: 1.w,
                    color: Colors.white,
                  ),
                if (globalStoreData.mProperty.value?.isVip() == true)
                  Expanded(
                      child: Column(
                    spacing: 5.w,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("月卡收益加成",
                          style: TextStyle(
                              fontSize: 10.sp,
                              height: 1,
                              fontFamily: FontFamily.jcytFont,
                              fontWeight: FontWeight.w700,
                              color: Colors.white)),
                      Row(
                        spacing: 2.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Image.asset(
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                              assetPath("fish_icon.png")),
                          Text("${reward?.bonus ?? 0}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  fontFamily: FontFamily.jcytFont,
                                  color: Colors.white))
                        ],
                      )
                    ],
                  )),
              ],
            )),
        Positioned(
            bottom: 58.w,
            left: 14.w,
            right: 14.w,
            child: Container(
              height: 14.w,
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(7.w)),
              ),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white,
                color: const Color(0xffFBCE75),
                borderRadius: BorderRadius.all(Radius.circular(7.w)),
              ),
            )),
        Positioned(
            bottom: 13.w,
            right: 13.w,
            child: GestureDetector(
              onTap: () {
                logic.takeOfflineReward(true);
              },
              child: Container(
                alignment: Alignment.center,
                width: 91.w,
                padding: EdgeInsets.only(bottom: 5.w),
                height: 36.w,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(assetPath(
                            "phone_main_offline_double_button.webp")))),
                child: Row(
                  spacing: 3.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                        width: 17.w,
                        fit: BoxFit.fill,
                        height: 17.w,
                        assetPath("phone_main_offline_double_icon.webp")),
                    Text("${logic.state.liveRewardMultiple.value}倍结算",
                        style: TextStyle(
                            fontSize: 11.sp,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_7C565B)),
                  ],
                ),
              ),
            )),
        Positioned(
            bottom: 13.w,
            left: 13.w,
            child: GestureDetector(
              onTap: () {
                logic.takeOfflineReward(false);
              },
              child: Image.asset(
                  width: 91.w,
                  fit: BoxFit.fill,
                  height: 36.w,
                  assetPath("phone_main_offline_take_button.png")),
            ))
      ],
    );
  }

  _noOfflineAward() {
    return UnconstrainedBox(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Mika直播间",
            style: TextStyle(
                shadows: const [
                  Shadow(
                      offset: Offset(0, 1),
                      color: Color(0x29000000),
                      blurRadius: 1.0)
                ],
                fontSize: 18.sp,
                fontFamily: FontFamily.jcytFont,
                fontWeight: FontWeight.w700,
                color: Colors.white)),
        SizedBox(
          height: 5.w,
        ),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
                child: Image.asset(
                    width: 84.w,
                    height: 84.w,
                    fit: BoxFit.fill,
                    assetPath("phone_main_head.png"))),
            Container(
              margin: EdgeInsets.only(top: 70.w),
              alignment: Alignment.center,
              width: 48.w,
              height: 22.w,
              decoration: BoxDecoration(
                  color: const Color(0xffEF6363),
                  borderRadius: BorderRadius.circular(50.w)),
              child: Text("待播",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            )
          ],
        ),
        SizedBox(
          height: 20.w,
        ),
        Text(noOffLineWord,
            style: TextStyle(
                shadows: const [
                  Shadow(
                      offset: Offset(0, 1),
                      color: Color(0x29000000),
                      blurRadius: 1.0)
                ],
                fontSize: 12.sp,
                fontFamily: FontFamily.jcytFont,
                fontWeight: FontWeight.w700,
                color: Colors.white)),
        SizedBox(
          height: 35.w,
        ),
        Image.asset(
          assetPath("phone_main_offline_button_wait.png"),
          width: 87.w,
          height: 35.w,
        ),
      ],
    ));
  }
}
