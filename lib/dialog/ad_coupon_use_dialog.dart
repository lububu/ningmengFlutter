import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/main.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

Future showAdCouponUseDialog(String source) {
  return Get.dialog(
      AdCouponUseDialog(
        source: source,
      ),
      barrierDismissible: true);
}

canUseAdCoupon(String source, Function(bool withCoupon) onSuccess) async {
  if ((globalStoreData.mProperty.value?.adCoupon ?? 0) <= 0) {
    onSuccess.call(false);
  } else {
    showAdCouponUseDialog(source).then(
      (value) {
        if (value is Map) {
          if (value['byCoupon'] == true) {
            onSuccess.call(true);
          } else {
            onSuccess.call(false);
          }
        }
      },
    );
  }
}

///使用广告优惠券弹窗、
class AdCouponUseDialog extends StatefulWidget {
  String source;

  AdCouponUseDialog({Key? key, required this.source}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _AdCouponUseDialogState();
  }
}

class _AdCouponUseDialogState extends State<AdCouponUseDialog> {
  final UserManager userManager = Get.find<UserManager>();

  @override
  void initState() {
    super.initState();
  }

  ///刷新商品，
  ///@param byVideo 是否通过小视频刷新
  freshConfirm(bool byVideo) async {
    if (byVideo) {
      Get.back(result: {"byCoupon": false});
    } else {
      final netData = await Api.post((client) {
        return client.spendAdCoupon(widget.source);
      }).catchError((e) {
        print(e.toString());
      });
      final count = netData?.adCoupon;
      if (count != null) {
        userManager.modifyProperty(adCoupon: count);
        Get.back(result: {"byCoupon": true});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: SizedBox(
            width: 306.w,
            height: 295.w,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: 33.w,
                  left: 0,
                  right: 0,
                  bottom: 54.w,
                  child: Image.asset(
                    assetPath("phone_dialog_bg.webp"),
                    fit: BoxFit.fill,
                    width: 218.w,
                    height: 251.w,
                  ),
                ),
                Positioned(
                    top: 0,
                    child: Image.asset(
                        width: 140.w,
                        fit: BoxFit.fitWidth,
                        assetPath("ad_coupon_icon.webp"))),
                Positioned(
                    bottom: 0,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        child: Image.asset(
                            width: 35.w,
                            height: 35.w,
                            fit: BoxFit.fill,
                            assetPath("login_dialog_one_close.png")),
                      ),
                    )),
                Positioned(
                    top: 114.w,
                    child: Text(
                      "是否使用免广告券？",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: const Color(0xFF845D5B),
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          decoration: TextDecoration.none), // 添加这行来消除黄线
                    )),
                Positioned(
                    top: 157.w,
                    right: 29.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            freshConfirm(true);
                          }.myThrottle(milliseconds: 3000),
                          child: Container(
                            width: 111.w,
                            padding: EdgeInsets.only(bottom: 3.w),
                            alignment: Alignment.center,
                            height: 44.w,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                              image: AssetImage(assetPath(
                                  "phone_dialog_button_bg_pink.webp")),
                            )),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 2.w,
                              children: [
                                Image.asset(
                                  width: 19.w,
                                  height: 19.w,
                                  fit: BoxFit.fill,
                                  assetPath("phone_dialog_video.webp"),
                                ),
                                Text(
                                  "小视频",
                                  style: TextStyle(
                                      color: const Color(0xFF7C565B),
                                      fontSize: 14.sp,
                                      decoration: TextDecoration.none), // 添加这行来消除黄线
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
                Positioned(
                  top: 205.w,
                  left: 34.w,
                  child: Container(
                    width: 102.w,
                    alignment: Alignment.center,
                    child: Obx(() {
                      return Text(
                        "免广告券数量:${globalStoreData.mProperty.value?.adCoupon ?? 0}",
                        style: TextStyle(
                            color: const Color(0xFFB8A19E), 
                            fontSize: 11.sp,
                            decoration: TextDecoration.none), // 添加这行来消除黄线
                      );
                    }),
                  ),
                ),
                Positioned(
                    top: 157.w,
                    left: 29.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            freshConfirm(false);
                          }.myThrottle(milliseconds: 500),
                          child: Container(
                            width: 111.w,
                            padding: EdgeInsets.only(bottom: 3.w),
                            alignment: Alignment.center,
                            height: 44.w,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                              image: AssetImage(assetPath(
                                  "phone_dialog_button_bg_yellow.webp")),
                            )),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 2.w,
                              children: [
                                Image.asset(
                                  width: 20.w,
                                  height: 20.w,
                                  fit: BoxFit.fill,
                                  assetPath("ad_coupon_button_icon.webp"),
                                ),
                                Text(
                                  "免广告券",
                                  style: TextStyle(
                                      color: const Color(0xFF7C565B),
                                      fontSize: 14.sp,
                                      decoration: TextDecoration.none), // 添加这行来消除黄线
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ))
              ],
            ),
          ),
        ),
        _buildGoldCount()
      ],
    );
  }

  _buildGoldCount() {
    return Positioned(
        right: 18.w,
        top: 20.w,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.w,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore, preventDuplicates: false,arguments: {"index": 0});
              },
              child: FishWidget(),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore, preventDuplicates: false,arguments: {"index": 1});
              },
              child: DiamondWidget(),
            )
          ],
        ));
  }
}