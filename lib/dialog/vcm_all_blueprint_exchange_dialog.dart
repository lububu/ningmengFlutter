import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/dialog/vcm_rewards_dialog.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:permission_handler/permission_handler.dart';

import '../bean/all_furniture_bean.dart';
import '../bean/diamond_to_fish_bean.dart';
import '../bean/sign_contract_result.dart';
import '../constant/ColorUtil.dart';
import '../core/permission/permission_util.dart';
import '../core/widget/gain_rewards/number_bounce_counter.dart';
import '../main.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import '../utils/save_to_album.dart';
import '../utils/text_input_limit.dart';
import '../view/main/bean/store_data.dart';

Future<dynamic> showVcmAllBlueprintExchangeDialog(String activityName, Furniture bean, bool isGot) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: true,
                child: VcmAllBlueprintExchangeDialog(activityName, bean, isGot)),
          ),
        );
      });
}

/// 全部图纸兑换弹窗
class VcmAllBlueprintExchangeDialog extends StatefulWidget {

  /// 活动名称
  String activityName = '';

  /// 家具信息
  Furniture bean;

  /// 是否已经获得
  bool isGot = false;

  VcmAllBlueprintExchangeDialog(
      this.activityName, this.bean, this.isGot, {Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VcmAllBlueprintExchangeDialogState();
  }
}

class _VcmAllBlueprintExchangeDialogState extends State<VcmAllBlueprintExchangeDialog> {

  final UserManager userManager = Get.find<UserManager>();

  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// 单价
  var fishCount = 0;

  /// 总价
  var totalPrice = 0;

  /// 购买数量
  var count = 1;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    fishCount = widget.bean.fish ?? 0;
    totalPrice = fishCount * count;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorFiltered(
                colorFilter: widget.isGot
                  ? const ColorFilter.matrix(<double>[
                      1, 0, 0, 0, 0,
                      0, 1, 0, 0, 0,
                      0, 0, 1, 0, 0,
                      0, 0, 0, 1, 0,
                      ])
                        : const ColorFilter.matrix(<double>[
                0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0,      0,      0,      1, 0,
                    ]),
                child: Container(
                  width: 310.w,
                  height: 390.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage(widget.bean.grade == 3 ? 'assets/images/illustrated_guide_furniture_dialog_ssr_bg.webp' : widget.bean.grade == 2 ? 'assets/images/illustrated_guide_furniture_dialog_sr_bg.webp' : 'assets/images/illustrated_guide_furniture_dialog_r_bg.webp'
                      ),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 211.w,
                        height: 62.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage(widget.bean.grade == 3 ? 'assets/images/illustrated_guide_furniture_dialog_bg_top.webp': widget.bean.grade == 2 ? 'assets/images/illustrated_guide_furniture_dialog_bg_sr_top.webp' : 'assets/images/illustrated_guide_furniture_dialog_bg_r_top.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: EdgeInsets.only(bottom: 12.w),
                        alignment: Alignment.center,
                        child: Text(
                          widget.activityName,
                          style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7D565B
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            (widget.isGot && widget.bean.cate?.parentCateId == 5) ? SizedBox(height: 20.w,) : SizedBox(height: 0.w,),
                            Container(
                              width: 145.w,
                              height: 145.w,
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_60E5DECA,
                                borderRadius: BorderRadius.all(Radius.circular(73)),
                              ),
                              padding: EdgeInsets.all(20.w),
                              child: Image.network(
                                widget.bean.popImg ?? '',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              (widget.isGot && widget.bean.cate?.parentCateId == 5) ? Container() : GestureDetector(
                child: Container(
                  width: 190.w,
                  height: 44.w,
                  margin: EdgeInsets.only(top: 16.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage('assets/images/vcm_exchange_blueprint_dialog_bg2.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '确认兑换',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700
                    ),
                  ),
                ),
                onTap: (){
                  beyGoods(widget.bean, count);
                },
              ),
              GestureDetector(
                child: Container(
                  color: Colors.transparent,
                  padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 24.w, bottom: 12.w),
                  child: Image.asset(
                    'assets/images/diamond_to_fish_dialog_close.webp',
                    width: 30.w,
                    height: 30.w,
                    fit: BoxFit.fill,
                  ),
                ),
                onTap: (){
                  Get.back();
                },
              ),
            ],
          ),
          Positioned(
            right: 40.w,
            top: 170.w,
            child: Image.asset(
              widget.bean.grade == 1 ? 'assets/images/vcm_get_dialog_r.webp' : widget.bean.grade == 2 ? 'assets/images/vcm_get_dialog_sr.webp' : 'assets/images/vcm_get_dialog_ssr.webp',
              fit: BoxFit.fill,
              width: 94.w,
              height: 94.w,
            ),
          ),
          Positioned(
            right: 0,
            top: statusBarHeight - 20.w,
            child: _buildGameCurrency(),
          ),
          Positioned(
            top: (widget.isGot && widget.bean.cate?.parentCateId == 5) ? 400.w : 324.w,
            child: Column(
              children: [
                ColorFiltered(
                  colorFilter: widget.isGot
                      ? const ColorFilter.matrix(<double>[
                    1, 0, 0, 0, 0,
                    0, 1, 0, 0, 0,
                    0, 0, 1, 0, 0,
                    0, 0, 0, 1, 0,
                  ])
                      : const ColorFilter.matrix(<double>[
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0,      0,      0,      1, 0,
                  ]),
                  child: Column(
                    children: [
                      Text(
                        '${widget.bean.name}',
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_7D565B
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 1.w, bottom: 1.w),
                        margin: EdgeInsets.only(top: 2.w),
                        decoration: BoxDecoration(
                          color: widget.bean.grade == 1 ? ColorUtil.color_499A81 : widget.bean.grade == 2 ? ColorUtil.color_4A8EA2 : ColorUtil.color_A06500,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        child: Text(
                          '${widget.bean.cate?.parentCateName ?? ''}-${widget.bean.cate?.name ?? ''}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.white
                          ),
                        ),
                      ),
                      Container(
                        width: 113.w,
                        height: 33.w,
                        margin: EdgeInsets.only(top: 6.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage('assets/images/vcm_all_blueprint_exchange_dialog_img.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img2.webp',
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(width: 4.w,),
                            Text(
                              '$totalPrice',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w600
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 14.w,),
                if(widget.bean.cate?.parentCateId != 5) Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      child: Container(
                        color: Colors.transparent,
                        padding: EdgeInsets.only(top: 4.w ,bottom: 4.w, left: 20.w, right: 6.w),
                        child: Image.asset(
                          'assets/images/vcm_all_blueprint_exchange_dialog_img_jian.webp',
                          width: 18.w,
                          height: 18.w,
                          fit: BoxFit.fill,
                        ),
                      ),
                      onTap: (){
                        _sub();
                      },
                    ),
                    Container(
                      width: 76.w,
                      height: 29.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                          AssetImage('assets/images/vcm_exchange_blueprint_dialog_kuang.webp'),
                          fit: BoxFit.fill, // 完全填充
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$count',
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700
                        ),
                      ),
                    ),
                    GestureDetector(
                      child: Container(
                        color: Colors.transparent,
                        padding: EdgeInsets.only(top: 4.w ,bottom: 4.w, left: 6.w, right: 20.w),
                        child: Image.asset(
                          'assets/images/vcm_all_blueprint_exchange_dialog_img_jia.webp',
                          width: 18.w,
                          height: 18.w,
                          fit: BoxFit.fill,
                        ),
                      ),
                      onTap: (){
                        _add();
                      },
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 游戏币
  Widget _buildGameCurrency() {
    return Row(
      children: [
        GestureDetector(
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 32.w,
                margin: EdgeInsets.only(left: 10.w),
                padding: EdgeInsets.only(left: 40.w, right: 8.w),
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => RollingText(
                      num: globalStoreData.fishCount.value,
                    )),
                    SizedBox(
                      width: 6.w,
                    ),
                    Image.asset(
                      'assets/images/task_add.png',
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              ),
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(99)),
                ),
                child: Image.asset(
                  'assets/images/task_yg.png',
                  fit: BoxFit.fill,
                ),
              )
            ],
          ),
          onTap: () {
            Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"entranceName": "全部图纸兑换弹窗小鱼干"});
          },
        ),

        SizedBox(width: 8.w,),

        GestureDetector(
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 32.w,
                margin: EdgeInsets.only(left: 10.w),
                padding: EdgeInsets.only(left: 40.w, right: 8.w),
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => RollingText(
                      num: globalStoreData.mProperty.value?.stones ?? 0,
                    )),
                    SizedBox(
                      width: 6.w,
                    ),
                    Image.asset(
                      'assets/images/task_add.png',
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              ),
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(99)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/fish_store_img1.webp',
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              )
            ],
          ),
          onTap: () {
            Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"index": 1, "entranceName": "全部图纸兑换弹窗钻石"});
          },
        )
      ],
    );
  }

  /// 加
  void _add() {
    setState(() {
      count++;
      totalPrice = fishCount * count;
    });
  }

  /// 减
  void _sub() {
    if (count > 1) {
      setState(() {
        count--;
        totalPrice = fishCount * count;
      });
    }
  }

  /// 购买商品
  beyGoods(Furniture furniture, int count) async {
    if(globalStoreData.fishCount.value < totalPrice){
      MyToastUtil.showFormalToast("你的小鱼干不够呦，快去打工给mika买家具吧");
      return;
    }

    final netData = await Api.post((client) {
      return client.beyGoods(furniture.id, count, discount: 0);
    }).catchError((e) {
      print(e.toString());
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast("购买失败:${e.toString()}");
      }
    });
    final fish = netData?.fish;

    if (fish != null) {
      userManager.modifyProperty(fish: fish);
      userManager.loadMyFurniture();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FURNITURE);
      Get.back(result: Awards("furniture", count: count, furniture: furniture));
    }
  }
}
