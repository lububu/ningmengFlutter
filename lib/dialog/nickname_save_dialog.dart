import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/ad_coupon_use_dialog.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/channel/ad_utils.dart';

import '../constant/ColorUtil.dart';
import '../core/widget/gain_rewards/number_bounce_counter.dart';
import '../main.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';

Future<dynamic> showNickNameSaveDialog(
    String meName, String otherName, String mikaName, Function onUpClick) {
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
                child: NickNameSaveDialog(
                  meName: meName,
                  otherName: otherName,
                  mikaName: mikaName,
                  onUpClick: onUpClick,
                )),
          ),
        );
      });
}

/// 身份证户籍更名确认弹窗
class NickNameSaveDialog extends StatefulWidget {
  var meName = '';
  var otherName = '';
  var mikaName = '';
  Function onUpClick;

  NickNameSaveDialog(
      {Key? key,
      required this.meName,
      required this.otherName,
      required this.mikaName,
      required this.onUpClick})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _INickNameSaveDialogState();
  }
}

class _INickNameSaveDialogState extends State<NickNameSaveDialog> {
  final UserManager userCenter = Get.find<UserManager>();

  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// 修改需要的小鱼干
  var needNumber = 0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    needNumber = globalStoreData.globalConfig.value?.changeMikaNameFish ?? 0;
    ssReportSSEEvent("ad_entrance_im",
        parameters: {"advertising_name": '户籍更名', "advertising_type": "激励"});
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(left: 34, right: 34),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      child: Container(
                        width: double.infinity,
                        height: 190.h,
                        margin: EdgeInsets.only(top: 79.h),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                                AssetImage('assets/images/wtd_set_edit_bg.png'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 54.h,
                            ),
                            Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Container(
                                  height: 10.h,
                                  margin: const EdgeInsets.only(top: 16),
                                  child: Image.asset(
                                    'assets/images/idcar_dialog_img7.webp',
                                    fit: BoxFit.cover,
                                    width: 140.w,
                                    height: 12.h,
                                  ),
                                ),
                                Text(
                                  '确定保存修改吗？',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B,
                                    decoration: TextDecoration.none,
                                    fontFamily: 'jcytFont',
                                  ),
                                )
                              ],
                            ),
                            Container(
                              margin: const EdgeInsets.only(
                                  left: 18, right: 18, top: 36),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      canUseAdCoupon("修改昵称", (value) {
                                        if (value) {
                                          showPublicNetWorkProgressDialog();
                                          doHttpUpdateCallName(true);
                                          ssReportSSEEvent('Ad_free_suc',
                                              parameters: {
                                                'advertising_name': '户籍更名',
                                                'number_remaining':
                                                    '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
                                              });
                                        } else {
                                          ssReportSSEEvent('ad_request_user',
                                              parameters: {
                                                'advertising_name': "户籍更名",
                                                'advertising_type': '激励广告'
                                              });
                                          AdUtils.showAdWithExtra("户籍更名",
                                              (model) {
                                            showPublicNetWorkProgressDialog();
                                            doHttpUpdateCallName(true);
                                          }, (code, msg) {});
                                        }
                                      });
                                    }.myThrottle(milliseconds: 3000),
                                    child: Container(
                                      width: 130.w,
                                      height: 48.h,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/head_save_btn_y_f.webp'),
                                          fit: BoxFit.fill, // 完全填充
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/head_save_sp.webp',
                                            width: 22.w,
                                            height: 22.w,
                                            fit: BoxFit.fill,
                                          ),
                                          SizedBox(
                                            width: 4.w,
                                          ),
                                          Text(
                                            '小视频保存',
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w700,
                                              color: ColorUtil.color_7C565B,
                                              decoration: TextDecoration.none,
                                              fontFamily: 'jcytFont',
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      if (globalStoreData.fishCount.value <
                                          needNumber) {
                                        MyToastUtil.showFormalToast(
                                            '小鱼干不足，快去做任务赚鱼干吧');
                                      } else {
                                        doHttpSpendFish();
                                      }
                                    }.myThrottle(milliseconds: 3000),
                                    child: Container(
                                      width: 130.w,
                                      height: 46.h,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/head_save_btn_y_h.webp'),
                                          fit: BoxFit.fill, // 完全填充
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/head_save_yg.webp',
                                            width: 22.w,
                                            height: 22.w,
                                            fit: BoxFit.fill,
                                          ),
                                          SizedBox(
                                            width: 4.w,
                                          ),
                                          Text(
                                            '$needNumber小鱼干保存',
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w700,
                                              color: ColorUtil.color_7C565B,
                                              decoration: TextDecoration.none,
                                              fontFamily: 'jcytFont',
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Image.asset(
                      'assets/images/id_car_nikename_img.webp',
                      width: 160.w,
                      height: 100.h,
                      fit: BoxFit.fill,
                    ),
                    Positioned(
                      right: 15.w,
                      top: 95.h,
                      child: GestureDetector(
                        child: Container(
                          color: Colors.transparent,
                          padding: const EdgeInsets.only(left: 15, bottom: 15),
                          child: Image.asset(
                            'assets/images/head_save_close.webp',
                            width: 24.w,
                            height: 24.h,
                            fit: BoxFit.fill,
                          ),
                        ),
                        onTap: () {
                          widget.onUpClick('');
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            top: statusBarHeight,
            child: _buildGameCurrency(),
          )
        ],
      ),
    );
  }

  /// 游戏币
  Widget _buildGameCurrency() {
    return GestureDetector(
      child: Container(
        margin: const EdgeInsets.only(right: 34),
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
      ),
      onTap: () {
        Get.toNamed(Routes.fishStore,
            preventDuplicates: false, arguments: {"entranceName": "户籍更名"});
      },
    );
  }

  /// 消耗鱼干
  doHttpSpendFish() async {
    final netData = await Api.post((client) {
      return client.spendFish(needNumber, "户籍更名");
    }).catchError((e) {
      if (e is RequestFailException) {
        if (e.msg == '`小鱼干不足`') {
          MyToastUtil.showFormalToast('小鱼干不足，快去做任务赚鱼干吧');
        } else {
          MyToastUtil.showFormalToast(e.msg);
        }
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
    final fish = netData?.fish;
    if (fish != null) {
      ssReportSSEEvent("resource_change", parameters: {
        "change_reason": "户籍更名",
        "change_name": "小鱼干",
        "change_type": "消耗",
        "change_number": needNumber,
      });
      await userCenter.modifyFish(fish);
      doHttpUpdateCallName(false);
    }
  }

  /// 修改双方爱称和Mika名称
  /// isAd：是否是看广告修改
  doHttpUpdateCallName(bool isAd) {
    Api.post((client) {
      return client.updateCallName(
          widget.meName == "-" ? null : widget.meName,
          widget.otherName == "-" ? null : widget.otherName,
          widget.mikaName == "-" ? null : widget.mikaName);
    }).then((result) async {
      if (isAd) {
        closePublicNetWorkProgressDialog();
        ssReportSSEEvent("ad_award_get",
            parameters: {"advertising_name": "户籍更名", "award": "解锁功能"});
      }
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_MODIFY_NICK_NAME);
      if (!isAd) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          Get.back();
          widget.onUpClick('up');
        });
      } else {
        Get.back();
        widget.onUpClick('up');
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
