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

import '../bean/current_activity_good_bean.dart';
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

Future<dynamic> showBlueprintBuyBottom(int index, CurrentActivityGoodBean currentActivityGoodBean) {
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    BlueprintBuyBottom(index: index, currentActivityGoodBean: currentActivityGoodBean),
  );
}

/// 购买图纸弹窗
class BlueprintBuyBottom extends StatefulWidget {
  int index;
  CurrentActivityGoodBean currentActivityGoodBean;

  BlueprintBuyBottom({required this.index, required this.currentActivityGoodBean, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _BlueprintBuyBottom();
  }
}

class _BlueprintBuyBottom extends State<BlueprintBuyBottom> {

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
            Container(
              width: double.infinity,
              height: 127.w,
              margin: EdgeInsets.only(top: 6.w),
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
              margin: EdgeInsets.only(top: 90.w),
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
                          height: 35.w,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network(
                              '${widget.currentActivityGoodBean.items![widget.index].img}',
                              fit: BoxFit.contain,
                              width: 130.w,
                              height: 130.w,
                            ),
                            SizedBox(
                              width: 14.w,
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 20.w),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    alignment: Alignment.bottomCenter,
                                    children: [
                                      Container(
                                        height: 10.h,
                                        margin: EdgeInsets.only(bottom: 2.w),
                                        decoration: BoxDecoration(
                                          color: ColorUtil.color_F8CC84,
                                          borderRadius:
                                          BorderRadius.circular(6.w),
                                        ),
                                        child: Text(
                                          '${widget.currentActivityGoodBean.activity!.name}·${widget.currentActivityGoodBean.items![widget.index].name}',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 20.sp,
                                              fontFamily: "jnbbhFont",
                                              color: Colors.transparent),
                                        ),
                                      ),
                                      Text(
                                        '${widget.currentActivityGoodBean.activity!.name}·${widget.currentActivityGoodBean.items![widget.index].name}',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 20.sp,
                                            fontFamily: "jnbbhFont",
                                            color: ColorUtil.color_7C565B),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 6.w,
                                  ),
                                  Text(
                                    widget.currentActivityGoodBean.items![widget.index].limitNum != 0 ? '每周限购${widget.currentActivityGoodBean.items![widget.index].limitNum}次' : '',
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_7C565B),
                                  ),
                                  Container(
                                    height: 25.h,
                                    margin: EdgeInsets.only(top: 10.w),
                                    padding: EdgeInsets.only(left: 8.w, right: 8.w),
                                    decoration: BoxDecoration(
                                      color: ColorUtil.color_F8CC84,
                                      borderRadius:
                                      BorderRadius.circular(12.w),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '¥${widget.currentActivityGoodBean.items![widget.index].price}',
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: ColorUtil.color_7C565B,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(
                              left: 36.w, right: 36.w, top: 20.w),
                          child: Row(
                            mainAxisAlignment: _buildGoodsList().length == 3 ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
                            children: _buildGoodsList(),
                          ),
                        ),
                        _buildBuyToAndroid(),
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
                      visible: widget.currentActivityGoodBean.items![widget.index].discounTxt != null,
                      child: Container(
                        width: 128.w,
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
                                '${widget.currentActivityGoodBean.items![widget.index].discounTxt}',
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    color: ColorUtil.color_845D5B,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: "jnbbhFont"),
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
                  )
                ],
              ),
            ),
            Positioned(
              left: 124.w,
              top: 35.w,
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

  /// Android支付选择布局
  _buildBuyToAndroid(){
    if(Platform.isAndroid){
      return Container(
        margin: EdgeInsets.only(top: 12.w, left: 88.w, right: 88.w),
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
    final payWay = (isAndroid) ? (paymentType == 1 ? "WECHAT" : "ALIPAY") : "APPLE";
    final themeActivityGoodId = (widget.currentActivityGoodBean.items?[widget.index].id ?? 0).toString();
    try {
      final superProperty = await TDAnalytics.getPresetProperties();
      final report = {
        "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
        "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
        "coins_type": "图纸礼包",
        "coins_name": "图纸礼包${widget.currentActivityGoodBean.items![widget.index].price}",
        "coins_price": "${widget.currentActivityGoodBean.items![widget.index].price}元",
        "coins_num": widget.currentActivityGoodBean.items![widget.index].stone,
        "coins_pay_type" : (isAndroid) ? (paymentType == 1 ? "微信" : "支付宝") : "apple",
      };
      final result = await Api.post((client) => client.createThemeOrder(payWay,themeActivityGoodId,'活动页礼包', jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
      if (result == null) {
        MyToastUtil.showFormalToast("支付失败");
        return;
      }
      ssReportSSEEvent("coins_order_click",
          parameters: {
            "coinspage_source": fishStoreLogic.state.frontEntranceName.value,
            "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
            "coins_type": "图纸礼包",
            "coins_name": "图纸礼包${widget.currentActivityGoodBean.items![widget.index].price}",
            "coins_price": "${widget.currentActivityGoodBean.items![widget.index].price}元",
            "coins_num": widget.currentActivityGoodBean.items![widget.index].stone,
            "coins_pay_type" : (isAndroid) ? (paymentType == 1 ? "微信" : "支付宝") : "apple",
            "order_id" : result.orderId
          });
      showPublicNetWorkProgressDialog();
      if (isAndroid) {
        _payForAndroid(result);
      } else {
        mPayUtil.payApple(widget.currentActivityGoodBean.items![widget.index].productId!, result.orderId, _payResult);
      }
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

  /// 商品列表
  List<Widget> _buildGoodsList() {
    var list = <Widget>[];
    if((widget.currentActivityGoodBean.items?[widget.index].coupon ?? 0) > 0){
      list.add(_buildCouponItem());
    }

    if((widget.currentActivityGoodBean.items?[widget.index].stone ?? 0) > 0){
      list.add(_buildDiamondItem());
    }

    if((widget.currentActivityGoodBean.items?[widget.index].fish ?? 0) > 0){
      list.add(_buildFishItem());
    }

    if(list.length < 3){
      list.add(SizedBox(width: 79.w, height: 79.w,));
    }

    return list;
  }

  /// 图纸item
  Widget _buildCouponItem() {
    return Column(
      mainAxisAlignment:
      MainAxisAlignment.center,
      crossAxisAlignment:
      CrossAxisAlignment.center,
      children: [
        Container(
            width: 79.w,
            height: 79.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFF8E0,
              borderRadius:
              BorderRadius.circular(29.w),
            ),
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Image.network(
                  widget.currentActivityGoodBean.theme!.ticketImg!,
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ],
            )),
        Container(
          width: 90.w,
          alignment: Alignment.center,
          margin: EdgeInsets.only(top: 12.w),
          child: Text(
            '${widget.currentActivityGoodBean.activity!.name}图纸x${widget.currentActivityGoodBean.items![widget.index].coupon}',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 10.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  /// 钻石Item
  Widget _buildDiamondItem() {
    return Column(
      mainAxisAlignment:
      MainAxisAlignment.center,
      crossAxisAlignment:
      CrossAxisAlignment.center,
      children: [
        Container(
            width: 79.w,
            height: 79.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFF8E0,
              borderRadius:
              BorderRadius.circular(29.w),
            ),
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/fish_store_img1.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ],
            )),
        Container(
          width: 90.w,
          alignment: Alignment.center,
          margin: EdgeInsets.only(top: 12.w),
          child: Text(
            '钻石x${widget.currentActivityGoodBean.items![widget.index].stone}',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 10.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  /// 小鱼干Item
  Widget _buildFishItem() {
    return Column(
      mainAxisAlignment:
      MainAxisAlignment.center,
      crossAxisAlignment:
      CrossAxisAlignment.center,
      children: [
        Container(
            width: 79.w,
            height: 79.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFF8E0,
              borderRadius:
              BorderRadius.circular(29.w),
            ),
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/fish_store_img2.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ],
            )),
        Container(
          width: 90.w,
          margin: EdgeInsets.only(top: 12.w),
          alignment: Alignment.center,
          child: Text(
            '小鱼干x${widget.currentActivityGoodBean.items![widget.index].fish}',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 10.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
