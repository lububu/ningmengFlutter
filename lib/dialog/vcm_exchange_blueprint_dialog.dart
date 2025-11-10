import 'dart:async';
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

Future<dynamic> showVcmExchangeBlueprintDialog(int activityId, String currentWeekName, String currentWeekImage, int exchangeNum, int diamondToBlueprint, int blueprintNum) {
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
                child: VcmExchangeBlueprintDialog(activityId:activityId, currentWeekName: currentWeekName, currentWeekImage: currentWeekImage, exchangeNum: exchangeNum, diamondToBlueprint: diamondToBlueprint, blueprintNum: blueprintNum,)),
          ),
        );
      });
}

/// 图纸兑换弹窗
class VcmExchangeBlueprintDialog extends StatefulWidget {

  /// 活动ID
  int activityId = 0;
  /// 当期周赛名称
  String currentWeekName;
  /// 当期图纸图片
  String currentWeekImage;
  /// 默认兑换数量
  int exchangeNum;
  /// 钻石兑换图纸比例
  int diamondToBlueprint;
  /// 图纸数量
  int blueprintNum;

  VcmExchangeBlueprintDialog(
      { required this.activityId,
        required this.currentWeekName,
        required this.currentWeekImage,
        required this.exchangeNum,
        required this.diamondToBlueprint,
        required this.blueprintNum,
        Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VcmExchangeBlueprintDialogState();
  }
}

class _VcmExchangeBlueprintDialogState extends State<VcmExchangeBlueprintDialog> {

  /// 状态栏高度
  var statusBarHeight = 0.0;
  /// 需要的钻石数量
  var needDiamond = 0;
  /// 默认兑换的数量
  var exchangeNum = 0;

  /// 长按定时器 - 加
  Timer? _addTimer;
  /// 长按定时器 - 减
  Timer? _subTimer;
  /// 长按是否已取消 - 加
  bool _addLongPressCanceled = false;
  /// 长按是否已取消 - 减
  bool _subLongPressCanceled = false;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    needDiamond = widget.diamondToBlueprint * widget.exchangeNum;
    exchangeNum = widget.exchangeNum;
  }

  @override
  void dispose() {
    _cancelAddTimer();
    _cancelSubTimer();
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
              Container(
                width: 314.w,
                height: 287.h,
                margin: const EdgeInsets.only(top: 24),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image:
                    AssetImage('assets/images/vcm_exchange_blueprint_dialog_bg.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 38.w,),
                    Text(
                      '兑换图纸',
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: ColorUtil.color_763C43,
                        fontWeight: FontWeight.w700,
                        fontFamily: "jnbbhFont",
                      ),
                    ),
                    SizedBox(height: 16.w,),
                    Row(
                      children: [
                        Container(
                          width: 90.w,
                          height: 86.w,
                          margin: EdgeInsets.only(left: 14.w),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image:
                              AssetImage('assets/images/vcm_exchange_blueprint_dialog_xx.webp'),
                              fit: BoxFit.fill, // 完全填充
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(
                                widget.currentWeekImage,
                                width: 45.w,
                                height: 45.w,
                                fit: BoxFit.fill,
                              )
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Container(
                              width: 172.w,
                              height: 23.w,
                              margin: EdgeInsets.only(left: 14.w),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image:
                                  AssetImage('assets/images/vcm_exchange_blueprint_dialog_bg1.webp'),
                                  fit: BoxFit.fill, // 完全填充
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${widget.currentWeekName}图纸',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtil.color_B57C00,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(height: 12.w,),
                            Text(
                              '${widget.currentWeekName}设计大赛中的设计图纸',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w700,
                              )
                            )
                          ],
                        )
                      ],
                    ),
                    Container(
                      width: 121.w,
                      height: 40.w,
                      margin: EdgeInsets.only(top: 16.w),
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
                            '$needDiamond',
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: ColorUtil.color_60A4C7,
                                fontWeight: FontWeight.w700
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 12.w,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          child: Container(
                            color: Colors.transparent,
                            padding: EdgeInsets.only(top: 4.w ,bottom: 4.w, left: 12.w, right: 6.w),
                            child: Image.asset(
                              'assets/images/vcm_exchange_blueprint_dialog_jian.webp',
                              width: 18.w,
                              height: 18.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          onTap: (){
                            _sub();
                          },
                          onLongPress: (){
                            _startContinuousSub();
                          },
                          onLongPressEnd: (_){
                            _cancelSubTimer();
                          },
                          onLongPressCancel: () {
                            _cancelSubTimer();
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
                            '${exchangeNum}',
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
                            padding: EdgeInsets.only(top: 4.w ,bottom: 4.w, left: 6.w, right: 12.w),
                            child: Image.asset(
                              'assets/images/vcm_exchange_blueprint_dialog_jia.webp',
                              width: 18.w,
                              height: 18.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          onTap: (){
                            _add();
                          },
                          onLongPress: (){
                            _startContinuousAdd();
                          },
                          onLongPressEnd: (_){
                            _cancelAddTimer();
                          },
                          onLongPressCancel: () {
                            _cancelAddTimer();
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
              GestureDetector(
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
                  doHttpExchange();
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
            Get.toNamed(Routes.fishStore, preventDuplicates:false, arguments: {"index": 1,"entranceName": "图纸工坊图纸不够弹窗小鱼干"});
          },
        ),
        SizedBox(
          width: 8.w,
        ),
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
                    RollingText(
                      num: widget.blueprintNum,
                    ),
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
                    Image.network(
                      widget.currentWeekImage,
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
            Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"index": 2, "entranceName": "图纸工坊图纸不够弹窗钻石"});
          },
        )
      ],
    );
  }

  /// 加
  void _add() {
    setState(() {
      if(widget.exchangeNum == 1){
        exchangeNum++;
      }else{
        exchangeNum = exchangeNum += 10;
      }
      needDiamond = widget.diamondToBlueprint * exchangeNum;
    });
  }

  /// 减
  void _sub() {
    if(widget.exchangeNum == 1){
      if (exchangeNum > 1) {
        setState(() {
          exchangeNum--;
          needDiamond = widget.diamondToBlueprint * exchangeNum;
        });
      }
    }else{
      if (exchangeNum > 10) {
        setState(() {
          exchangeNum = exchangeNum -= 10;
          needDiamond = widget.diamondToBlueprint * exchangeNum;
        });
      }
    }
  }

  /// 取消加定时器
  void _cancelAddTimer() {
    _addLongPressCanceled = true;
    if (_addTimer != null) {
      _addTimer!.cancel();
      _addTimer = null;
    }
  }

  /// 取消减定时器
  void _cancelSubTimer() {
    _subLongPressCanceled = true;
    if (_subTimer != null) {
      _subTimer!.cancel();
      _subTimer = null;
    }
  }

  /// 开始连续加
  void _startContinuousAdd() {
    _addLongPressCanceled = false;
    // 延迟300毫秒后开始连续加，避免立即触发[5](@ref)
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!_addLongPressCanceled) {
        // 每隔100毫秒执行一次加操作[1,2](@ref)
        _addTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
          if (!_addLongPressCanceled) {
            _add();
          }
        });
      }
    });
  }

  /// 开始连续减
  void _startContinuousSub() {
    _subLongPressCanceled = false;
    // 延迟300毫秒后开始连续减
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!_subLongPressCanceled) {
        // 每隔100毫秒执行一次减操作
        _subTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
          if (!_subLongPressCanceled) {
            _sub();
          }
        });
      }
    });
  }

  /// 兑换图纸
  void doHttpExchange() async {
    if (needDiamond > (globalStoreData.mProperty.value?.stones ?? 0)) {
      MyToastUtil.showFormalToast('你的钻石不够哦');
      return;
    }

    Api.post((client) {
      return client.exchange(widget.activityId, exchangeNum);
    }).then((result) async {
      Get.back(result: {"bean": result, "exchangeNum": exchangeNum});
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
