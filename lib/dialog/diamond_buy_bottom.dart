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

import '../bean/diamond_page_buy_bean.dart';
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

Future<dynamic> showDiamondBuyBottom(int index, DiamondPageBuyBean diamondPageBuyBean) {
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    DiamondBuyBottom(index: index, diamondPageBuyBean:diamondPageBuyBean),
  );
}

/// 购买钻石弹窗
class DiamondBuyBottom extends StatefulWidget {

  int index;
  DiamondPageBuyBean diamondPageBuyBean;

  DiamondBuyBottom({required this.index, required this.diamondPageBuyBean, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _DiamondBuyBottom();
  }
}

class _DiamondBuyBottom extends State<DiamondBuyBottom> {

  final fishStoreLogic = Get.find<FishStoreLogic>();

  /// 支付方式,1：微信、2：支付宝
  var paymentType = 1;

  bool isAndroid = false;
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
    isAndroid = Platform.isAndroid;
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
            SizedBox(
              width: double.infinity,
              height: 127.w,
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/fish_left_mika.webp',
                    width: 115.w,
                    height: 127.w,
                    fit: BoxFit.fill,
                  ),
                  Expanded(
                    child: GestureDetector(
                      child: Container(
                        color: Colors.transparent,
                      ),
                      onTap: (){
                        Get.back();
                      },
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 80.w),
              child: Stack(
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
                          height: 50.w,
                        ),
                        Container(
                          width: double.infinity,
                          height: 210.w,
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              Image.asset(
                                'assets/images/diamond_page_buy_bg.webp',
                                width: 224.w,
                                height: 195.w,
                                fit: BoxFit.fill,
                              ),
                              Positioned(
                                top: 16.w,
                                child: Image.asset(
                                  'assets/images/diamond_page_buy_test.webp',
                                  width: 145.w,
                                  height: 145.w,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Positioned(
                                bottom: 56.w,
                                child: Text(
                                  '${widget.diamondPageBuyBean.items![widget.index].stone}',
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      color: ColorUtil.color_7C565B
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 60.w,
                                top: 20.w,
                                child: Visibility(
                                  visible: !widget.diamondPageBuyBean.items![widget.index].isFirstPay(widget.diamondPageBuyBean.paidProductIds),
                                  child: Text(
                                    '+${widget.diamondPageBuyBean.items![widget.index].stone!}',
                                    style: TextStyle(
                                        fontSize: 27.sp,
                                        color: ColorUtil.color_7C565B
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0.w,
                                child: Text(
                                  '¥${widget.diamondPageBuyBean.items![widget.index].price}',
                                  style: TextStyle(
                                      fontSize: 30.sp,
                                      color: ColorUtil.color_7C565B
                                  ),
                                ),
                              ),
                            ],
                          ),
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
                    top: 22.w,
                    child: Visibility(
                      visible: !widget.diamondPageBuyBean.items![widget.index].isFirstPay(widget.diamondPageBuyBean.paidProductIds),
                      child: Container(
                        width: 148.w,
                        height: 56.w,
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(left: 12.w, right: 12.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/blueprint_buy_bottom_discount.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              margin: EdgeInsets.only(bottom: 12.w),
                              child: Image.asset(
                                'assets/images/blueprint_buy_bottom_xx.webp',
                                width: 18.w,
                                height: 18.w,
                                fit: BoxFit.fill,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(bottom: 12.w),
                              child: Text(
                                '首充双倍',
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: FontFamily.jcytFont),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(bottom: 12.w),
                              child: Image.asset(
                                'assets/images/blueprint_buy_bottom_xx.webp',
                                width: 18.w,
                                height: 18.w,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 124.w,
              top: 25.w,
              child: Stack(
                children: [
                  Container(
                    width: 152.w,
                    height: 65.w,
                    margin: EdgeInsets.only(bottom: 12.w),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/blueprint_buy_bottom_qp1.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      '客官~\n走过路过，不要错过',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 55.w,
                    child: Image.asset(
                      'assets/images/blueprint_buy_bottom_qp2.webp',
                      width: 28.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    ),
                  )
                ],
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
      margin: EdgeInsets.only(top: 8.w, left: 88.w, right: 88.w),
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
              padding: EdgeInsets.only(top: 12, bottom: 16.w),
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
    var productId = widget.diamondPageBuyBean.items![widget.index].productId!;
    try {
      final superProperty = await TDAnalytics.getPresetProperties();
      final report = {
        "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
        "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
        "coins_type": "钻石",
        "coins_name": "钻石${widget.diamondPageBuyBean.items![widget.index].price}",
        "coins_price": "${widget.diamondPageBuyBean.items![widget.index].price}元",
        "coins_num": !widget.diamondPageBuyBean.items![widget.index].isFirstPay(widget.diamondPageBuyBean.paidProductIds) ? (widget.diamondPageBuyBean.items![widget.index].stone! * 2) : (widget.diamondPageBuyBean.items![widget.index].stone),
        "coins_pay_type" : paymentType == 1 ? "微信" : "支付宝",
      };
      final result = await Api.post((client) => client.createStoneOrder(payWay,productId,'商店钻石购买', jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }
      ssReportSSEEvent("coins_order_click",
          parameters: {
            "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
            "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
            "coins_type": "钻石",
            "coins_name": "钻石${widget.diamondPageBuyBean.items![widget.index].price}",
            "coins_price": "${widget.diamondPageBuyBean.items![widget.index].price}元",
            "coins_num": !widget.diamondPageBuyBean.items![widget.index].isFirstPay(widget.diamondPageBuyBean.paidProductIds) ? (widget.diamondPageBuyBean.items![widget.index].stone! * 2) : (widget.diamondPageBuyBean.items![widget.index].stone),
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
      var stone = !widget.diamondPageBuyBean.items![widget.index].isFirstPay(widget.diamondPageBuyBean.paidProductIds) ? (widget.diamondPageBuyBean.items![widget.index].stone)! * 2 : widget.diamondPageBuyBean.items?[widget.index].stone;
      Get.back(result: stone);
    } else {
      print("支付失败：${code}---${msg}");
      MyToastUtil.showFormalToast("支付失败");
    }
  }
}
