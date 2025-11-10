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
import '../constant/ColorUtil.dart';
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

Future<dynamic> showVipBuyBottom(String productId, String vipType, double price) {
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    VipBuyBottom(productId: productId, vipType: vipType, price: price),
  );
}

/// 购买月卡弹窗
class VipBuyBottom extends StatefulWidget {

  String productId;
  String vipType;
  double price;

  VipBuyBottom({required this.productId, required this.vipType, required this.price, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VipBuyBottom();
  }
}

class _VipBuyBottom extends State<VipBuyBottom> {

  final fishStoreLogic = Get.find<FishStoreLogic>();

  /// 支付方式,1：微信、2：支付宝
  var paymentType = 1;

  late PayUtils mPayUtil;

  @override
  void initState() {
    super.initState();
    if(globalStoreData.globalConfig.value!.defaultPayway == 'wechat'){
      paymentType = 1;
    }else{
      paymentType = 2;
    }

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
        Expanded(
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
            ),
            onTap: (){
              Get.back();
            },
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(top: 27.w),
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
                        widget.vipType,
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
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
                          '¥${widget.price}',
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
                    child: Container(
                      margin:
                      EdgeInsets.only(bottom: 16.w),
                      child: Image.asset(
                        'assets/images/blueprint_buy_bottom_btn.webp',
                        width: 246.w,
                        height: 60.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                    onTap: () {
                      pay();
                    },
                  ),
                ],
              ),
            ),
            Positioned(
              right: 26.w,
              child: GestureDetector(
                onTap: () => {Get.back()},
                child: Image.asset(assetPath("idb_img2.png")),
              ),
            ),
            Positioned(
              left: 22.w,
              child: Image.asset(assetPath("vip_buy_bottom_img.webp"), width: 79.w, height: 81.w,),
            )
          ],
        )
      ],
    );
  }

  /// 支付选择布局
  _buildBuy(){
    if(Platform.isAndroid){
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
    }else{
      return Container();
    }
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
    try {
      final superProperty = await TDAnalytics.getPresetProperties();
      final report = {
        "refer_entrance": fishStoreLogic.state.frontEntranceName.value,
        "paid_payment": paymentType == 1 ? "微信" : "支付宝",
        "order_type": widget.vipType,
      };
      final result = await Api.post((client) => client.createVipOrder(payWay,widget.productId,'活动页月卡充值', jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }
      ssReportSSEEvent("vip_order_click",parameters: {
        "refer_entrance": fishStoreLogic.state.frontEntranceName.value,
        "paid_payment": paymentType == 1 ? "微信" : "支付宝",
        "order_type": widget.vipType,
        "order_id": result.orderId});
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
