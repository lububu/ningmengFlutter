import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:mika/utils/channel/method_channel_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/logic.dart';
import 'package:mika/view/phone/state.dart';
import 'package:mika/view/phone/widget/phone_fresh_ad_coupon_dialog.dart';

///刷新商品弹窗
class PhoneFreshGoodsDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _PhoneFreshGoodsDialogState();
  }
}

class _PhoneFreshGoodsDialogState extends State<PhoneFreshGoodsDialog> {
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
    ssReportSSEEvent('furniture_store_change_ck');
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
      ssReportSSEEvent("ad_entrance_im",
          parameters: {"advertising_name": "宜家", "advertising_type": "激励"});
    }
  }

  ///刷新商品，
  ///@param byVideo 是否通过小视频刷新
  freshConfirm(bool byVideo) async {
    if (byVideo) {
      ///有免广告券弹免广告券弹窗
      if ((globalStoreData.mProperty.value?.adCoupon ?? 0) > 0) {
        logic.putPage(PhoneFreshAdCouponDialog(callback: (useCoupon) async {
          if (!useCoupon) {
            ssReportSSEEvent('ad_request_user', parameters: {
              'advertising_name': '宜家',
              'advertising_type': '激励广告'
            });
            AdUtils.showAdWithExtra('宜家', (model) {
              print("广告完成");
              lastFreshVideoTime = DateTime.now().millisecondsSinceEpoch;
              MySPUtil.set("last_fresh_video_time_${userManager.user?.code}",
                  lastFreshVideoTime);
              adFreshEnable();
              ssReportSSEEvent("furniture_store_change_suc",
                  parameters: {"way": "看视频"});
              ssReportSSEEvent("ad_award_get", parameters: {
                "advertising_name": "宜家",
                "award": "换一换",
              });
              logic.backPress();
              logic.backPress();
              Future.delayed(const Duration(milliseconds: 500), () {
                logic.loadData(forceFresh: true);
              });
            }, (a, b) {
              print("广告完成2");
              if (a != AdUtil.RESULT_CODE_JUMP) {
                MyToastUtil.showFormalToast("广告加载失败");
              }
            });
          } else {
            ssReportSSEEvent('Ad_free_suc', parameters: {
              'advertising_name': '宜家',
              'number_remaining': '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
            });
            final netData = await Api.post((client) {
              return client.spendAdCoupon("商店刷新");
            }).catchError((e) {
              print(e.toString());
            });
            final count = netData?.adCoupon;
            if (count != null) {
              lastFreshVideoTime = DateTime.now().millisecondsSinceEpoch;
              MySPUtil.set("last_fresh_video_time_${userManager.user?.code}",
                  lastFreshVideoTime);
              adFreshEnable();
              userManager.modifyProperty(adCoupon: count);
              // ssReportSSEEvent("furniture_store_change_suc",
              //     parameters: {"way": "小鱼干"});
              logic.backPress();
              logic.backPress();
              Future.delayed(const Duration(milliseconds: 500), () {
                logic.loadData(forceFresh: true);
              });
            }
          }
        }));
        return;
      }
    } else {
      print("刷新商品:");
      if ((globalStoreData.fishCount.value) <
          state.freshGoodsNeedFishCount.value) {
        return;
      }
      logic.loadData(forceFresh: true);
      final netData = await Api.post((client) {
        return client.spendFish(state.freshGoodsNeedFishCount.value, "商店刷新");
      }).catchError((e) {
        print(e.toString());
      });
      final fish = netData?.fish;
      if (fish != null) {
        userManager.modifyFish(fish);
        ssReportSSEEvent("furniture_store_change_suc",
            parameters: {"way": "小鱼干"});
        logic.backPress();
      }
    }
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
                color: const Color(0x99070000),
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
            padding: EdgeInsets.only(top: 175.w),
            child: Image.asset(
                width: 94.w,
                height: 94.w,
                fit: BoxFit.fill,
                assetPath("phone_dialog_fresh_icon.webp"))),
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
              "确定刷新姨家百货吗？",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: const Color(0xFF7C565B),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.sp),
            )),
        Positioned(
            top: 312.w,
            left: 51.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    if (!state.adFreshEnable.value) {
                      return;
                    }
                    freshConfirm(true);
                  }.myThrottle(milliseconds: 3000),
                  child: Container(
                    width: 86.w,
                    alignment: Alignment.center,
                    height: 34.w,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage(assetPath(state.adFreshEnable.value
                          ? "phone_dialog_button_bg_pink.webp"
                          : "phone_dialog_button_bg_gray.webp")),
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
                              color: state.adFreshEnable.value
                                  ? const Color(0xFF7C565B)
                                  : const Color(0x807C565B),
                              fontSize: 11.sp),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            )),
        Obx(() {
          return (!state.adFreshEnable.value)
              ? Positioned(
                  top: 351.w,
                  left: 50.w,
                  child: Container(
                    width: 86.w,
                    alignment: Alignment.center,
                    child: Obx(() {
                      return Text(
                        state.adSurplusTime.value,
                        style: TextStyle(
                            color: const Color(0xFFB8A19E), fontSize: 10.sp),
                      );
                    }),
                  ),
                )
              : const SizedBox();
        }),
        Positioned(
            top: 312.w,
            right: 51.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    print("鱼干刷新");
                    if (state.freshGoodsNeedFishCount.value >
                        (globalStoreData.fishCount.value)) {
                      state.showFishNotEnoughDialog.value = true;
                    } else {
                      freshConfirm(false);
                    }
                  }.myThrottle(milliseconds: 3000),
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
                      spacing: 5.w,
                      children: [
                        Image.asset(
                          width: 17.w,
                          height: 17.w,
                          fit: BoxFit.fill,
                          assetPath("fish_icon_new.webp"),
                        ),
                        Obx(() => Text(
                              "${state.freshGoodsNeedFishCount.value}",
                              style: TextStyle(
                                  color: const Color(0xFF7C565B),
                                  fontSize: 11.sp),
                            ))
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
