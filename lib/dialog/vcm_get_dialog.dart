import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:permission_handler/permission_handler.dart';

import '../bean/design_make_bean.dart';
import '../bean/diamond_to_fish_bean.dart';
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

Future<dynamic> showVcmGetDialog(int count, List<DesignMakeItem> itemList) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(canPop: false, child: VcmGetDialog(count: count, itemList: itemList)),
          ),
        );
      });
}

/// 周赛-收下
class VcmGetDialog extends StatefulWidget {

  int count;
  List<DesignMakeItem> itemList;

  VcmGetDialog({
    required this.count, required this.itemList, Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VcmGetDialogState();
  }
}

class _VcmGetDialogState extends State<VcmGetDialog>
    with TickerProviderStateMixin {
  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// 背景旋转控制器-单抽
  late AnimationController animationController;

  /// 背景旋转控制器-十抽
  List<AnimationController> animationControllers = [];

  @override
  void initState() {
    super.initState();

    statusBarHeight = MediaQuery.of(Get.context!).padding.top;

    animationController = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    for(var i = 0; i < 10; i++){
      animationControllers.add(
          AnimationController(
            value: 0,
            vsync: this,
            duration: const Duration(seconds: 5),
          )..repeat()
      );
    }

    Future.delayed(const Duration(milliseconds: 300), () {
      AudioPlayerUtil.play('audio/get_success/get_success.mp3');
    });
  }

  @override
  dispose() {
    AudioPlayerUtil.stopType();
    animationController.dispose();
    for (var element in animationControllers) {
      element.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: widget.count == 1 ? _buildSingle() : _buildTen(),
    );
  }

  /// 单次
  Widget _buildSingle() {
    return Column(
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
            Positioned(
              top: 0,
              child: Image.asset(
                'assets/images/vcm_get_dialog_img1.webp',
                width: 376.w,
                height: 90.w,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              top: 0,
              child: Image.asset(
                'assets/images/vcm_get_dialog_img2.webp',
                width: 181.w,
                height: 74.w,
                fit: BoxFit.fill,
              ),
            ),
            Stack(
              children: [
                Container(
                  width: 186.w,
                  height: 186.w,
                  padding: EdgeInsets.all(50.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(widget.itemList[0].grade == 1 ? 'assets/images/vcm_get_dialog_r_yuan_bg.webp' : widget.itemList[0].grade == 2 ? 'assets/images/vcm_get_dialog_sr_yuan_bg.webp' : 'assets/images/vcm_get_dialog_ssr_yuan_bg.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Image.network(
                    widget.itemList[0].popImg ?? '',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 0,
                  child: Image.asset(
                    widget.itemList[0].grade == 1 ? 'assets/images/vcm_get_dialog_r.webp' : widget.itemList[0].grade == 2 ? 'assets/images/vcm_get_dialog_sr.webp' : 'assets/images/vcm_get_dialog_ssr.webp',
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
                  image: AssetImage(widget.itemList[0].grade == 1 ? 'assets/images/vcm_get_dialog_r_bg.webp' : widget.itemList[0].grade == 2 ? 'assets/images/vcm_get_dialog_sr_bg.webp' : 'assets/images/vcm_get_dialog_ssr_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '新的物品！',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: widget.itemList[0].grade == 1 ? ColorUtil.color_499A81 : widget.itemList[0].grade == 2 ? ColorUtil.color_4A8EA2 : ColorUtil.color_A06500,
                  fontWeight: FontWeight.w700,
                  fontFamily: "jnbbhFont",
                ),
              ),
            ),
            GestureDetector(
              onTap: (){
                AudioPlayerUtil.play('audio/furniture/furniture.mp3');
                Future.delayed(const Duration(milliseconds: 800), () {
                  Get.back();
                });
              }.myThrottle(milliseconds: 3000),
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
            )
          ],
        )
      ],
    );
  }

  /// 十次
  Widget _buildTen() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Column(
          children: [
            Container(
              width: 376.w,
              margin: EdgeInsets.only(top: 160.w),
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Image.asset(
                    'assets/images/vcm_get_dialog_img1.webp',
                    width: 376.w,
                    height: 90.w,
                    fit: BoxFit.fill,
                  ),
                  Image.asset(
                    'assets/images/vcm_get_dialog_img2.webp',
                    width: 181.w,
                    height: 74.w,
                    fit: BoxFit.fill,
                  )
                ],
              ),
            ),
            _buildTenFirst(),
            SizedBox(height: 20.w,),
            _buildTenSecond(),
            SizedBox(height: 20.w,),
            _buildTenThird(),
            GestureDetector(
              onTap: (){
                AudioPlayerUtil.play('audio/furniture/furniture.mp3');
                Future.delayed(const Duration(milliseconds: 800), () {
                  Get.back();
                });
              }.myThrottle(milliseconds: 3000),
              child: Container(
                width: 122.w,
                height: 39.w,
                alignment: Alignment.center,
                margin: EdgeInsets.only(top: 30.w),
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
            )
          ],
        ),
        LottieBuilder.asset(
          fit: BoxFit.contain,
          "assets/lottie/ribbon/data.json",
          repeat: false,
          animate: true,
        )
      ],
    );
  }

  /// 十次-第一排
  Widget _buildTenFirst(){
    List<Widget> list = [];
    for(var i = 0; i < 3; i++){
      final type = widget.itemList[i].grade == 1 ? 'r' : widget.itemList[i].grade == 2 ? 'sr' : 'ssr';
      list.add(_buildTenItem(type, i));
    }

    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: list
    );
  }

  /// 十次-第二排
  Widget _buildTenSecond(){
    List<Widget> list = [];
    for(var i = 3; i < 7; i++){
      final type = widget.itemList[i].grade == 1 ? 'r' : widget.itemList[i].grade == 2 ? 'sr' : 'ssr';
      list.add(_buildTenItem(type, i));
    }

    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: list
    );
  }

  /// 十次-第三排
  Widget _buildTenThird(){
    List<Widget> list = [];
    for(var i = 7; i < 10; i++){
      final type = widget.itemList[i].grade == 1 ? 'r' : widget.itemList[i].grade == 2 ? 'sr' : 'ssr';
      list.add(_buildTenItem(type, i));
    }

    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: list
    );
  }

  /// 十次-单个
  Widget _buildTenItem(String type, int index){
    return Container(
      width: type == 'ssr' ? 90.w : 80.w,
      height: type == 'ssr' ? 90.w : 80.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if(type == 'ssr') AnimatedBuilder(
            animation: animationControllers[index],
            builder: (context, child) {
              final value = animationController.value;
              return Transform.rotate(
                angle: 2 * pi * value,
                child: child,
              );
            },
            child: Image.asset(
              'assets/images/vcm_get_dialog_cs_item_bg.webp',
              width: 92.w,
              height: 82.w,
              fit: BoxFit.fill,
            ),
          ),
          Container(
            width: 66.w,
            height: 66.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(type == 'ssr' ? 'assets/images/vcm_get_dialog_ssr_yuan_bg.webp' : type == 'sr' ? 'assets/images/vcm_get_dialog_sr_yuan_bg.webp' : 'assets/images/vcm_get_dialog_r_yuan_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Image.network(
              widget.itemList[index].popImg ?? '',
              width: 67.w,
              height: 67.w,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            right: 6.w,
            top: 6.w,
            child: Image.asset(
              type == 'ssr' ? 'assets/images/vcm_get_dialog_ssr.webp' : type == 'sr' ? 'assets/images/vcm_get_dialog_sr.webp' : 'assets/images/vcm_get_dialog_r.webp',
              width: 38.w,
              height: 35.w,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
    );
  }
}
