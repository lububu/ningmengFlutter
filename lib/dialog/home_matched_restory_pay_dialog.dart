import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/global_config.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/core/constant/Configs.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/net/api.dart';
import 'package:mika/pay/pay_utils.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../main.dart';
import '../utils/Analytics.dart';

Future showHomeMatchedRestorePayDialog(Histories histories) {
  return Get.dialog(HomeMatchedRestorePayDialog(histories),
      barrierDismissible: true);
}

///恢复数据支付页面
class HomeMatchedRestorePayDialog extends StatefulWidget {
  Histories histories;

  HomeMatchedRestorePayDialog(this.histories, {Key? key}) : super(key: key);

  @override
  _HomeMatchedRestorePayDialogState createState() =>
      _HomeMatchedRestorePayDialogState();
}

class _HomeMatchedRestorePayDialogState
    extends State<HomeMatchedRestorePayDialog> {
  RestoreOrderConfig? config;
  bool isIos = false;
  bool payWithWX = true;
  PayUtils mPayUtil = PayUtils();
  int money = 3;

  @override
  void initState() {
    super.initState();
    isIos = Platform.isIOS;
    config = globalStoreData.globalConfig.value?.restoreOrderConfig;
    if (config != null) {
      money = Platform.isIOS ? (config!.iosMoney) : config!.money;
    }

    ssReportSSEEvent('home0_mate_page2_pay_im');
  }

  confirmPay() async {
    final superProperty = await TDAnalytics.getPresetProperties();

    if (isIos) {
      final report = {
        "paid_payment": "apple",
      };
      final result = await Api.post(
          (client) => client.createRestoreOrder(
              'APPLE',
              widget.histories.mikaNo,
              jsonEncode(report),
              jsonEncode(superProperty)),
          isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }

      ssReportSSEEvent('home0_mate_page2_pay_order_click',
          parameters: {"order_id": result.orderId, "paid_payment": "apple"});

      showPublicNetWorkProgressDialog();
      mPayUtil.payApple("recover_data_3", result.orderId, _payResult);
    } else {
      final report = {"paid_payment": payWithWX ? "微信" : "支付宝"};
      try {
        final result = await Api.post(
            (client) => client.createRestoreOrder(
                payWithWX ? "WECHAT" : "ALIPAY",
                widget.histories.mikaNo,
                jsonEncode(report),
                jsonEncode(superProperty)),
            isShowDialog: true);
        if (result == null) {
          MyToastUtil.showFormalToast("创建订单失败拉");
          return;
        }

        ssReportSSEEvent('home0_mate_page2_pay_order_click', parameters: {
          "order_id": result.orderId,
          "paid_payment": payWithWX ? "微信" : "支付宝"
        });
        showPublicNetWorkProgressDialog();
        if (payWithWX) {
          mPayUtil.payWithWx(result, _payResult);
        } else {
          mPayUtil.payWithZFB(result, _payResult);
        }
      } catch (e) {
        print(e);
        MyToastUtil.showFormalToast("创建订单失败拉");
      }
    }
  }

  _payResult(int code, String? msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {
      MyToastUtil.showFormalToast("支付成功");
      Get.back(result: true);
    } else {
      print("支付失败：${code}---${msg}");
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 375.w,
        decoration: const BoxDecoration(
            image: DecorationImage(
          fit: BoxFit.fill,
          centerSlice: const Rect.fromLTRB(0, 60, 375, 70),
          image: AssetImage('assets/images/main_store_bg.png'),
        )),
        child: Stack(alignment: Alignment.topCenter, children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 19.w,
              ),
              Text(
                "恢复数据",
                style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.jcytFont,
                    color: const Color(0xFF7C565B)),
              ),
              SizedBox(
                height: 15.w,
              ),
              Text(
                "¥${money}",
                style: TextStyle(
                    fontSize: 38.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF482E31)),
              ),
              buildCard(),
              if (!isIos)
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    setState(() {
                      payWithWX = false;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                        top: 10.w, left: 38.w, right: 38.w, bottom: 10.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                            width: 24.w,
                            height: 24.w,
                            fit: BoxFit.fill,
                            assetPath("pay_icon_zfb.webp")),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "支付宝支付",
                          style: TextStyle(
                              fontSize: 14.sp, color: const Color(0xFF482E31)),
                        ),
                        Spacer(),
                        Image.asset(
                          payWithWX
                              ? "assets/images/icon_unselect.webp"
                              : 'assets/images/icon_selected.webp',
                          width: 22.w,
                          height: 22.w,
                        ),
                      ],
                    ),
                  ),
                ),
              if (!isIos)
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    setState(() {
                      payWithWX = true;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                        top: 10.w, left: 38.w, right: 38.w, bottom: 10.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                            width: 24.w,
                            height: 24.w,
                            fit: BoxFit.fill,
                            assetPath("pay_icon_wx.webp")),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "微信支付",
                          style: TextStyle(
                              fontSize: 14.sp, color: const Color(0xFF482E31)),
                        ),
                        Spacer(),
                        Image.asset(
                          payWithWX
                              ? "assets/images/icon_selected.webp"
                              : 'assets/images/icon_unselect.webp',
                          width: 22.w,
                          height: 22.w,
                        ),
                      ],
                    ),
                  ),
                ),
              SizedBox(
                height: 10.w,
              ),
              GestureDetector(
                onTap: () {
                  confirmPay();
                },
                child: Container(
                  width: 310.w,
                  height: 54.w,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              'assets/images/button_bg_yellow.png'))),
                  alignment: Alignment.center,
                  child: Text(
                    "确认",
                    style: TextStyle(
                        fontFamily: FontFamily.jcytFont,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: const Color(0xFF7C565B)),
                  ),
                ),
              ),
              SizedBox(
                height: 6.w,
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
                      fontSize: 12.sp, color: const Color(0xFFF6BD5C)),
                ),
              ),
              SizedBox(
                height: 20.w,
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/match_restore_pay_indicator.webp',
              width: 98.w,
              height: 63.w,
            ),
          ),
          Positioned(
            top: 20.w,
            right: 29.w,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(
                'assets/images/login_dialog_one_close.png',
                width: 25.w,
                height: 25.w,
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget buildCard() {
    final item = widget.histories;
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: 260.w,
          height: 146.w,
          margin: EdgeInsets.all(15.w),
          padding: EdgeInsets.only(left: 6.w, right: 6.w, top: 30.w),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(21.w),
              border: Border.all(color: const Color(0xFFFFD35C), width: 3.w),
              boxShadow: [
                BoxShadow(color: const Color(0xCCFFD193), blurRadius: 12.w)
              ]),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                spacing: 9.w,
                children: [
                  _buildInfoItem(
                    "领证时间:${(item.startTime?.substring(0, 10)?.replaceAll("-", ".")) ?? ""}",
                  ),
                  _buildInfoItem("砖石x${item.stones ?? 0}",
                      icon: "assets/images/gain_rewards_dialog_diamond.webp"),
                  _buildInfoItem("家具x${item.funitureCount ?? 0}",
                      icon: "assets/images/match_history_icon_furniture.webp")
                ],
              ),
              Spacer(),
              Column(
                spacing: 9.w,
                children: [
                  _buildInfoItem(
                    "绝交时间:${(item.lastDay?.substring(0, 10)?.replaceAll("-", ".")) ?? ""}",
                  ),
                  _buildInfoItem("小鱼干x${item.fish ?? 0}",
                      icon: "assets/images/fish_icon_new.webp"),
                  _buildInfoItem("房间x${item.room ?? 0}",
                      icon: "assets/images/match_history_icon_room.webp")
                ],
              )
            ],
          ),
        ),
        Container(
          width: 77.w,
          height: 31.w,
          margin: EdgeInsets.only(top: 8.w),
          alignment: Alignment.center,
          padding: EdgeInsets.only(top: 6.w, left: 3.w),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image:
                      AssetImage('assets/images/match_history_title_bg.webp'))),
          child: Text(
            item.name ?? "回忆",
            style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jcytFont,
                color: const Color(0xFFAC3C37)),
          ),
        ),
        Positioned(
          top: 0,
          left: 6.w,
          child: Image.asset(
            'assets/images/match_history_star.webp',
            width: 47.w,
            height: 34.w,
          ),
        ),
        Positioned(
          bottom: 5.w,
          right: 5.w,
          child: Transform.rotate(
            angle: pi,
            child: Image.asset(
              'assets/images/match_history_star.webp',
              width: 47.w,
              height: 34.w,
            ),
          ),
        ),
      ],
    );
  }

  _buildInfoItem(String info, {String? icon}) {
    return Container(
      width: 115.w,
      height: 27.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: const Color(0xFFFFEFF1),
          borderRadius: BorderRadius.circular(16.w)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 5.w,
        children: [
          if (icon != null)
            Image.asset(
              icon,
              width: 17.w,
              height: 17.w,
              fit: BoxFit.fill,
            ),
          Text(
            info,
            style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jcytFont,
                color: const Color(0xFF845D5B)),
          )
        ],
      ),
    );
  }
}
