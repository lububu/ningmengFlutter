import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/logic.dart';
import 'package:mika/view/phone/state.dart';

///刷新商品弹窗
class PhoneFreshAdCouponDialog extends StatefulWidget {
  Function(bool userAdCoupon) callback;
  bool showDialogBg = false;

  PhoneFreshAdCouponDialog({required this.callback, this.showDialogBg = false});

  @override
  State<StatefulWidget> createState() {
    return _PhoneFreshAdCouponDialogState();
  }
}

class _PhoneFreshAdCouponDialogState extends State<PhoneFreshAdCouponDialog> {
  final PhoneLogic logic = Get.put(PhoneLogic());
  final PhoneState state = Get.find<PhoneLogic>().state;

  final UserManager userManager = Get.find<UserManager>();
  var lastFreshVideoTime = 0;

  @override
  void initState() {
    super.initState();
    lastFreshVideoTime = MySPUtil.get<int>(
            "last_fresh_video_time_${globalStoreData.mUserInfoState.rxUser.value?.code}") ??
        0;
    adFreshEnable();
  }

  final adCodeTime = const Duration(hours: 1).inMilliseconds;

  adFreshEnable() {
    final surTime = (adCodeTime -
            (DateTime.now().millisecondsSinceEpoch - lastFreshVideoTime)) /
        1000;

    if (surTime > 0) {
      if (state.adFreshEnable.value != false) {
        state.adFreshEnable.value = false;
      }
      final minus = (surTime ~/ 60).toInt();
      final second = (surTime % 60).toInt();
      state.adSurplusTime.value =
          "广告剩余：${minus.toString().padLeft(2, "0")}:${second.toString().padLeft(2, "0")}";
      print("刷新小视频广告冷却时间:${state.adSurplusTime.value}");
      Future.delayed(const Duration(seconds: 1), () {
        adFreshEnable();
      });
    } else {
      state.adFreshEnable.value = true;
    }
  }

  showAdCoupon() {}

  ///刷新商品，
  ///@param byVideo 是否通过小视频刷新
  freshConfirm(bool byVideo) async {
    widget.callback.call(!byVideo);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
            left: 17,
            top: 14,
            right: 17,
            bottom: 71,
            child: GestureDetector(
              onTap: () {
                logic.backPress();
              },
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(10.w),
                color: widget.showDialogBg
                    ? ColorUtil.color_dialog_bg
                    : Colors.transparent,
              ),
            )),
        Positioned(
          top: 141.w,
          left: 34.w,
          right: 34.w,
          child: Image.asset(
            assetPath("phone_dialog_bg.webp"),
            fit: BoxFit.fill,
            width: 218.w,
            height: 251.w,
          ),
        ),
        Container(
            alignment: Alignment.topCenter,
            padding: EdgeInsets.only(top: 174.w),
            child: Image.asset(
                width: 106.w,
                fit: BoxFit.fitWidth,
                assetPath("ad_coupon_icon.webp"))),
        Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(bottom: 150.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                logic.backPress();
              },
              child: Container(
                padding: EdgeInsets.all(15.w),
                child: Image.asset(
                    width: 21.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                    assetPath("phone_dialog_close.webp")),
              ),
            )),
        Positioned(
            top: 270.w,
            left: 0,
            right: 0,
            child: Text(
              "是否使用免广告券？",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: const Color(0xFF7C565B),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.sp),
            )),
        Positioned(
            top: 312.w,
            right: 51.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    freshConfirm(true);
                  }.myThrottle(milliseconds: 3000),
                  child: Container(
                    width: 86.w,
                    alignment: Alignment.center,
                    height: 34.w,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage(
                          assetPath("phone_dialog_button_bg_pink.webp")),
                    )),
                    padding: EdgeInsets.only(bottom: 3.w),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 5.w,
                      children: [
                        Image.asset(
                          width: 17.w,
                          height: 17.w,
                          fit: BoxFit.fill,
                          assetPath("phone_dialog_video.webp"),
                        ),
                        Text(
                          "小视频",
                          style: TextStyle(
                              color: const Color(0xFF7C565B), fontSize: 11.sp),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            )),
        Positioned(
          top: 351.w,
          left: 50.w,
          child: Container(
            width: 96.w,
            alignment: Alignment.center,
            child: Obx(() {
              return Text(
                "免广告券数量:${globalStoreData.mProperty.value?.adCoupon ?? 0}",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFFB8A19E),
                  fontSize: 10.sp,
                ),
              );
            }),
          ),
        ),
        Positioned(
            top: 312.w,
            left: 51.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    freshConfirm(false);
                  }.myThrottle(milliseconds: 500),
                  child: Container(
                    width: 86.w,
                    padding: EdgeInsets.only(bottom: 3.w),
                    alignment: Alignment.center,
                    height: 34.w,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage(
                          assetPath("phone_dialog_button_bg_yellow.webp")),
                    )),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 3.w,
                      children: [
                        Image.asset(
                          width: 16.w,
                          height: 16.w,
                          fit: BoxFit.fill,
                          assetPath("ad_coupon_button_icon.webp"),
                        ),
                        Text(
                          "免广告券",
                          style: TextStyle(
                              color: const Color(0xFF7C565B), fontSize: 11.sp),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ))
      ],
    );
  }
}
