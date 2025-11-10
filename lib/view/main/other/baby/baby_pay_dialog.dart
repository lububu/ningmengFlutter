import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/pay_order_data.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/constant/Configs.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/main.dart';
import 'package:mika/net/api.dart';
import 'package:mika/pay/pay_utils.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/utils.dart';
import 'package:thinking_analytics/td_analytics.dart';

Future showBabyPayDialog(int day) {
  return Get.dialog(
      useSafeArea: false,
      Dialog(
          backgroundColor: Colors.transparent,
          alignment: Alignment.bottomCenter,
          insetPadding: EdgeInsets.zero,
          child: BabyPayDialog(
            day: day,
          )),
      barrierDismissible: true,
      barrierColor: ColorUtil.color_dialog_bg,
      transitionDuration: const Duration(milliseconds: 300));
}

///孵化直接付费弹窗
class BabyPayDialog extends StatefulWidget {
  int day;

  BabyPayDialog({Key? key, this.day = 0}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _BabyPayDialogState();
  }
}

class _BabyPayDialogState extends State<BabyPayDialog> {
  bool isAndroid = false;
  bool payTypeWX = true;
  int money = 3;
  late PayUtils mPayUtil;

  @override
  void initState() {
    super.initState();
    mPayUtil = PayUtils();
    isAndroid = Platform.isAndroid;
    ssReportSSEEvent('mika1_promptly_im', parameters: {
      'day': widget.day.toString(),
    });
  }

  @override
  dispose() {
    super.dispose();
    mPayUtil.dispose();
  }

  /// 支付
  _startPay() async {
    final superProperty = await TDAnalytics.getPresetProperties();
    final payWay = (isAndroid) ? (payTypeWX ? "WECHAT" : "ALIPAY") : "APPLE";

    final report = {
      'paid_payment': isAndroid ? (payTypeWX ? "微信" : "支付宝") : "apple",
    };
    try {
      final result = await Api.post(
          (client) => client.createHatchOrder(
              payWay, jsonEncode(report), jsonEncode(superProperty)),
          isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }
      ssReportSSEEvent('mika1_promptly_order_click', parameters: {
        'day': widget.day.toString(),
        'paid_payment': isAndroid ? (payTypeWX ? "微信" : "支付宝") : "apple",
        'order_id': result.orderId,
      });
      showPublicNetWorkProgressDialog();
      if (isAndroid) {
        _payForAndroid(result);
      } else {
        mPayUtil.payApple("incubation_3", result.orderId, _payResult);
      }
    } catch (e) {
      print(e);
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  ///android支付
  _payForAndroid(PayOrderData data) async {
    if (payTypeWX) {
      mPayUtil.payWithWx(data, _payResult);
    } else {
      mPayUtil.payWithZFB(data, _payResult);
    }
  }

  _payResult(code, msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {
      ssReportSSEEvent('mika1_promptly_pay_success', parameters: {
        'day': widget.day.toString(),
      });

      /// 支付成功
      MyToastUtil.showFormalToast("支付成功");
      Get.back(result: true);
    } else {
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
            top: 15.w,
            right: 25.w,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(
                  width: 51.w,
                  height: 31.w,
                  fit: BoxFit.fill,
                  assetPath("main_store_close.webp")),
            )),
        Positioned(
            top: 39.w,
            left: 0,
            right: 0,
            child: Image.asset(
                fit: BoxFit.fill, assetPath("dialog_bottom_bg.png"))),
        Positioned(
            bottom: 0,
            child: Container(
              width: 400.w,
              height: 100.w,
              color: Colors.white,
            )),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 400.w,
              height: 1.w,
            ),
            Container(
              margin: EdgeInsets.only(right: 30.w),
              child: Image.asset(
                  width: 212.w, height: 101.w, assetPath("baby_pay_icon.webp")),
            ),
            SizedBox(
              height: 10.w,
            ),
            Text(
              "钞能力孵化${globalStoreData.mUserInfoState.rxUser.value?.mika?.name ?? "mika"}",
              style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF7C565B),
                  fontFamily: FontFamily.jnbbhFont),
              textAlign: TextAlign.center,
            ),
            Text(
              "一键解锁全功能",
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFFB38447),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 14.w,
            ),
            Container(
              width: 72.w,
              height: 34.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: const Color(0xFFF8CC84),
                  borderRadius: BorderRadius.circular(12.w)),
              child: Text(
                "¥${money}",
                style: TextStyle(
                  fontSize: 22.sp,
                  color: const Color(0xFF7C565B),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 7.w,
            ),
            if (isAndroid)
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 43.w,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (!payTypeWX) {
                        setState(() {
                          payTypeWX = true;
                        });
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      child: Row(
                        spacing: 4.w,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            width: 20.w,
                            height: 20.w,
                            assetPath((payTypeWX)
                                ? "pay_type_select.webp"
                                : "pay_type_unselect.webp"),
                          ),
                          Text(
                            "微信支付",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: const Color(0xFF333333),
                                fontFamily: FontFamily.jcytFont),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (payTypeWX) {
                        setState(() {
                          payTypeWX = false;
                        });
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      child: Row(
                        spacing: 4.w,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            width: 20.w,
                            height: 20.w,
                            assetPath((!payTypeWX)
                                ? "pay_type_select.webp"
                                : "pay_type_unselect.webp"),
                          ),
                          Text(
                            "支付宝支付",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: const Color(0xFF333333),
                                fontFamily: FontFamily.jcytFont),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            SizedBox(
              height: 7.w,
            ),
            GestureDetector(
              onTap: () {
                _startPay();
              },
              child: Image.asset(
                  width: 246.w,
                  height: 60.w,
                  fit: BoxFit.fill,
                  assetPath("baby_pay_confirm.webp")),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.webview, parameters: {
                  "url": Configs.APPURLMEMBERSERVICES,
                  "title": '会员服务协议',
                });
              },
              child: Text(
                "《会员服务协议》",
                style: TextStyle(
                  fontSize: 11.sp,
                  color: const Color(0xFF96BEED),
                ),
              ),
            ),
            SizedBox(
              height: 30.w,
            ),
          ],
        )
      ],
    );
  }
}
