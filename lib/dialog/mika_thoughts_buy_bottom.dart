import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../bean/pay_order_data.dart';
import '../bean/regard_activitie_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/constant/Configs.dart';
import '../core/permission/permission_util.dart';
import '../core/widget/gain_rewards/number_bounce_counter.dart';
import '../main.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../pay/pay_utils.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import '../utils/save_to_album.dart';
import '../utils/text_input_limit.dart';
import '../utils/utils.dart';
import '../view/fish_store/logic.dart';

Future<dynamic> showMikaThoughtsBuyBottom(RegardActivitieGood regardActivitieGood) {
  return Get.bottomSheet(
    enableDrag: false,
    MikaThoughtsBuyBottom(regardActivitieGood:regardActivitieGood),
  );
}

/// 购买心意弹窗
class MikaThoughtsBuyBottom extends StatefulWidget {

  RegardActivitieGood regardActivitieGood;

  MikaThoughtsBuyBottom({required this.regardActivitieGood, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MikaThoughtsBuyBottom();
  }
}

class _MikaThoughtsBuyBottom extends State<MikaThoughtsBuyBottom> {

  /// 支付方式,1：微信、2：支付宝
  var paymentType = 1;

  late PayUtils mPayUtil;

  @override
  void initState() {
    super.initState();
    mPayUtil = PayUtils();
  }

  @override
  dispose() {
    super.dispose();
    mPayUtil.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Stack(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(top: 140.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/dialog_bottom_bg.png'),
                  centerSlice: Rect.fromLTRB(50, 50, 200, 200),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 55.w,
                  ),
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: 80.w,
                        height: 12.h,
                        decoration: BoxDecoration(
                          color: ColorUtil.color_55F8CC84,
                          borderRadius:
                          BorderRadius.circular(6.w),
                        ),
                      ),
                      Text(
                        widget.regardActivitieGood.name ?? '',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20.sp,
                            fontFamily: "jnbbhFont",
                            color: ColorUtil.color_7C565B),
                      )
                    ],
                  ),
                  SizedBox(height: 14.w,),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 34.h,
                        padding: EdgeInsets.only(left: 15.w, right: 15.w),
                        decoration: BoxDecoration(
                          color: ColorUtil.color_F8CC84,
                          borderRadius:
                          BorderRadius.circular(12.w),
                        ),
                        child: Text(
                          '¥${widget.regardActivitieGood.price}',
                          style: TextStyle(
                              fontSize: 20.sp,
                              color: ColorUtil.color_7C565B
                          ),
                        ),
                      )
                    ],
                  ),
                  _buildBuy(),
                  GestureDetector(
                    child: Image.asset(
                      'assets/images/blueprint_buy_bottom_btn.webp',
                      width: 246.w,
                      height: 60.w,
                      fit: BoxFit.fill,
                    ),
                    onTap: () {
                      pay();
                    },
                  ),
                  GestureDetector(
                    child: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.only(left: 40.w, right: 40.w, top: 12.w, bottom: 16.w),
                      child: Text(
                        '购买协议',
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_F6BD5C
                        ),
                      ),
                    ),
                    onTap: (){
                      Get.toNamed(Routes.webview, parameters: {
                        "url": Configs.BYE_PRIVACY,
                        "title": '购买协议',
                      });
                    },
                  )
                ],
              ),
            ),
            Image.asset(
              'assets/images/mika_thoughts_buy_img.webp',
              width: 375.w,
              height: 206.w,
              fit: BoxFit.fill,
            ),
            Positioned(
              right: 0,
              top: 100.w,
              child: GestureDetector(
                child: Container(
                  color: Colors.transparent,
                  padding: EdgeInsets.only(
                      right: 50.w, top: 12.w, left: 20.w, bottom: 20.w),
                  child: Image.asset(
                    'assets/images/mika_thoughts_dialog_close.webp',
                    width: 24.w,
                    height: 24.w,
                    fit: BoxFit.fill,
                  ),
                ),
                onTap: () {
                  Get.back();
                },
              ),
            )
          ],
        )
      ],
    );
  }

  /// 支付选择布局
  _buildBuy(){
    return Container(
      margin: EdgeInsets.only(top: 18.w, left: 88.w, right: 88.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(top: 12.w, bottom: 16.w),
              color: Colors.transparent,
              child: Row(
                children: [
                  Image.asset(
                    paymentType == 1 ? 'assets/images/blueprint_buy_bottom_select_y.webp' : 'assets/images/blueprint_buy_bottom_select_n.webp',
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    '微信支付',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_333333,
                    ),
                  )
                ],
              ),
            ),
            onTap: (){
              checkPaymentType(1);
            },
          ),
          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(top: 12.w, bottom: 16.w),
              color: Colors.transparent,
              child: Row(
                children: [
                  Image.asset(
                    paymentType == 2 ? 'assets/images/blueprint_buy_bottom_select_y.webp' : 'assets/images/blueprint_buy_bottom_select_n.webp',
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    '支付宝支付',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_333333,
                    ),
                  )
                ],
              ),
            ),
            onTap: (){
              checkPaymentType(2);
            },
          )
        ],
      ),
    );
  }

  /// 切换支付方式
  checkPaymentType(int type){
    setState(() {
      paymentType = type;
    });
  }

  /// 支付
  pay() async {
    final payWay = paymentType == 1 ? "WECHAT" : "ALIPAY";
    var id = widget.regardActivitieGood.id ?? 0;
    try {
      final superProperty = await TDAnalytics.getPresetProperties();
      final report = {
        "coinspage_source": "首页付费活动",
        "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
        "coins_type": "付费活动",
        "coins_name": "付费活动${widget.regardActivitieGood.price}",
        "coins_price": "${widget.regardActivitieGood.price}元",
        "coins_num": widget.regardActivitieGood.stone,
        "coins_pay_type" : paymentType == 1 ? "微信" : "支付宝",
      };
      final result = await Api.post((client) => client.createRegardOrder(payWay,id, jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }
      ssReportSSEEvent("coins_order_click",
          parameters: {
            "coinspage_source": "首页付费活动",
            "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
            "coins_type": "付费活动",
            "coins_name": "付费活动${widget.regardActivitieGood.price}",
            "coins_price": "${widget.regardActivitieGood.price}元",
            "coins_num": widget.regardActivitieGood.stone,
            "coins_pay_type" : paymentType == 1 ? "微信" : "支付宝",
            "order_id" : result.orderId
          });
      showPublicNetWorkProgressDialog();
      _payForAndroid(result);
    } catch (e) {
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  ///android支付
  _payForAndroid(PayOrderData data) async {
    if (paymentType == 1) {
      mPayUtil.payWithWx(data, _payResult);
    } else {
      mPayUtil.payWithZFB(data, _payResult);
    }
  }

  /// 支付结果
  _payResult(code, msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {
      MyToastUtil.showFormalToast("支付成功");
      Get.back(result: true);
    } else {
      print("支付失败：${code}---${msg}");
      MyToastUtil.showFormalToast("支付失败");
    }
  }
}
