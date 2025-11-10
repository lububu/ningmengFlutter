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

import '../bean/diamond_to_fish_bean.dart';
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

Future<dynamic> showDiamondToFishDialog(DiamondToFishItem item, Function exchange) {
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
                child: DiamondToFishDialog(item: item,exchange: exchange,)),
          ),
        );
      });
}

/// 钻石兑换鱼干弹窗
class DiamondToFishDialog extends StatefulWidget {

  DiamondToFishItem item;
  Function exchange;

  DiamondToFishDialog(
      {required this.item, required this.exchange, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _DiamondToFishDialogState();
  }
}

class _DiamondToFishDialogState extends State<DiamondToFishDialog> {

  /// 状态栏高度
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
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
              Container(
                width: 327.w,
                height: 302.h,
                margin: const EdgeInsets.only(top: 24),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image:
                    AssetImage('assets/images/diamond_to_fish_dialog_bg.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      margin: EdgeInsets.only(left: 42.w, top: 49.w),
                      child: Text(
                        '钻石兑换小鱼干',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_56797C,
                          fontFamily: "jnbbhFont",
                        ),
                      ),
                    ),
                    Container(
                      width: 140.w,
                      height: 140.w,
                      margin: EdgeInsets.only(top: 15.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                          AssetImage('assets/images/diamond_to_fish_dialog_bg1.webp'),
                          fit: BoxFit.fill, // 完全填充
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.w),
                            child: Image.network(
                              widget.item.img,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Positioned(
                            bottom: 18.w,
                            child: Text(
                              '${widget.item.fish}',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: 121.w,
                      height: 40.w,
                      margin: EdgeInsets.only(top: 12.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                          AssetImage('assets/images/diamond_to_fish_dialog_bg2.webp'),
                          fit: BoxFit.fill, // 完全填充
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/fish_store_img1.webp',
                            width: 24.w,
                            height: 24.w,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(width: 4.w,),
                          Text(
                            '${widget.item.stone}',
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: ColorUtil.color_60A4C7,
                                fontWeight: FontWeight.w700
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              GestureDetector(
                child: Container(
                  width: 190.w,
                  height: 44.h,
                  margin: const EdgeInsets.only(top: 24),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage('assets/images/diamond_to_fish_dialog_btn.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Text(
                    '确认兑换',
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B
                    ),
                  ),
                ),
                onTap: (){
                  _doHttpExchangeFishGood();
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
              )
            ],
          ),
          Positioned(
            right: 0,
            top: statusBarHeight - 20.w,
            child: _buildGameCurrency(),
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
            Get.toNamed(Routes.fishStore ,preventDuplicates: false);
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
            Get.toNamed(Routes.fishStore,preventDuplicates: false);
          },
        )
      ],
    );
  }

  /// 钻石兑换鱼干
  _doHttpExchangeFishGood() {
    Api.post((client) {
      return client.exchangeFishGood(widget.item.id);
    }).then((result) async {
      Get.back();
      widget.exchange();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
