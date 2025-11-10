import 'dart:io';
import 'dart:math';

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

import '../bean/diamond_to_fish_bean.dart';
import '../bean/sign_contract_result.dart';
import '../constant/ColorUtil.dart';
import '../core/audio/audio_player_util.dart';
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

Future<dynamic> showVcmAllBlueprintExchangeGetDialog(Awards bean) {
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
                child: VcmAllBlueprintExchangeGetDialog(bean)),
          ),
        );
      });
}

/// 全部图纸兑换弹窗-获取奖励
class VcmAllBlueprintExchangeGetDialog extends StatefulWidget {

  /// 家具信息
  Awards bean;

  VcmAllBlueprintExchangeGetDialog(
      this.bean, {Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VcmAllBlueprintExchangeGetDialogState();
  }
}

class _VcmAllBlueprintExchangeGetDialogState extends State<VcmAllBlueprintExchangeGetDialog> with TickerProviderStateMixin{

  late AnimationController animationController;

  /// 状态栏高度
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    animationController = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  dispose() {
    animationController.dispose();
    super.dispose();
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
              Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedBuilder(
                    animation: animationController,
                    builder: (context, child) {
                      final value = animationController.value;
                      return Transform.rotate(
                        angle: 2 * pi * value,
                        child: child,
                      );
                    },
                    child: Image.asset(
                      'assets/images/vcm_get_dialog_bg.webp',
                      width: 421.w,
                      height: 379.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Stack(
                    children: [
                      Container(
                        width: 186.w,
                        height: 186.w,
                        padding: EdgeInsets.all(30.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(widget.bean.furniture?.grade == 3 ? 'assets/images/vcm_get_dialog_ssr_yuan_bg.webp' : widget.bean.furniture?.grade == 2 ? 'assets/images/vcm_get_dialog_sr_yuan_bg.webp' : 'assets/images/vcm_get_dialog_r_yuan_bg.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Image.network(
                          widget.bean.furniture?.popImg ?? '',
                          width: 139.w,
                          height: 139.w,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: Image.asset(
                          widget.bean.furniture?.grade == 3 ? 'assets/images/vcm_get_dialog_ssr.webp' : widget.bean.furniture?.grade == 2 ? 'assets/images/vcm_get_dialog_sr.webp' : 'assets/images/vcm_get_dialog_r.webp',
                          width: 74.w,
                          height: 71.w,
                          fit: BoxFit.fill,
                        ),
                      )
                    ],
                  ),
                  Container(
                    width: 135.w,
                    height: 38.w,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 160.w),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(widget.bean.furniture?.grade == 3 ? 'assets/images/vcm_get_dialog_ssr_bg.webp' : widget.bean.furniture?.grade == 2 ? 'assets/images/vcm_get_dialog_sr_bg.webp' : 'assets/images/vcm_get_dialog_r_bg.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      '新的物品！',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: widget.bean.furniture?.grade == 1 ? ColorUtil.color_499A81 : widget.bean.furniture?.grade == 2 ? ColorUtil.color_4A8EA2 : ColorUtil.color_A06500,
                        fontWeight: FontWeight.w700,
                        fontFamily: "jnbbhFont",
                      ),
                    ),
                  ),
                  GestureDetector(
                    child: Container(
                      width: 132.w,
                      height: 49.w,
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 360.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/vcm_get_dialog_btn.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '收下',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: ColorUtil.color_A06500,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    onTap: (){
                      AudioPlayerUtil.play('audio/reward/reward.mp3');
                      Future.delayed(const Duration(milliseconds: 600), () {
                        Get.back();
                      });
                    },
                  )
                ],
              )
            ],
          ),
          Positioned(
            right: 0,
            top: statusBarHeight - 20.w,
            child: _buildGameCurrency(),
          ),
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
            Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"entranceName": "全部图纸兑换收下弹窗小鱼干"});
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
            Get.toNamed(Routes.fishStore,preventDuplicates: false,arguments: {"index": 1,"entranceName": "全部图纸兑换收下弹窗钻石"});
          },
        )
      ],
    );
  }
}
