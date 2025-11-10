import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/ad_coupon_use_dialog.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:permission_handler/permission_handler.dart';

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

Future<dynamic> showHeadSaveDialog(
    String title, String headUrl, int changeType, Function onUpClick) {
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
                canPop: false,
                child: ShowHeadSaveDialog(
                  title: title,
                  headUrl: headUrl,
                  changeType: changeType,
                  onUpClick: onUpClick,
                )),
          ),
        );
      });
}

/// 保存头像弹窗
class ShowHeadSaveDialog extends StatefulWidget {
  var title = '';
  var headUrl = '';
  var changeType = 0;
  Function onUpClick;

  ShowHeadSaveDialog(
      {Key? key,
      required this.title,
      required this.headUrl,
      required this.changeType,
      required this.onUpClick})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ShowHeadSaveDialogState();
  }
}

class _ShowHeadSaveDialogState extends State<ShowHeadSaveDialog> {
  final UserManager userCenter = Get.find<UserManager>();

  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// 修改需要的小鱼干
  var needNumber = 0;

  /// 标题名称
  var title = '';

  /// 头像URL
  var headUrl = '';

  /// 修改头像类型,0官方头像、1自定义头像
  var changeType = 0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    needNumber = globalStoreData.globalConfig.value?.chengeHeadFish ?? 0;

    title = widget.title;
    headUrl = widget.headUrl;
    changeType = widget.changeType;

    ssReportSSEEvent("ad_entrance_im", parameters: {
      "advertising_name": changeType == 0 ? '换头像套图' : '换头像上传',
      "advertising_type": "激励"
    });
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
                        height: 250.h,
                        margin: const EdgeInsets.only(top: 24),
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
                              height: 28.h,
                            ),
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorUtil.color_7D565B,
                                decoration: TextDecoration.none,
                                fontFamily: 'jcytFont',
                              ),
                            ),
                            Container(
                              width: 145.w,
                              height: 145.w,
                              margin: const EdgeInsets.only(top: 19),
                              decoration: BoxDecoration(
                                color: ColorUtil.color_FDF5EC,
                                borderRadius: BorderRadius.circular(20.w),
                                image: DecorationImage(
                                  image: NetworkImage(headUrl),
                                  fit: BoxFit.fill,
                                ),
                                border: Border.all(
                                  color: ColorUtil.color_FAE2BA,
                                  width: 3,
                                  style: BorderStyle.solid,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Image.asset(
                      'assets/images/head_save_top_img.webp',
                      width: 226.w,
                      height: 45.h,
                      fit: BoxFit.fill,
                    ),
                    Positioned(
                      right: 15.w,
                      top: 35.h,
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
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(left: 34, right: 34, top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        canUseAdCoupon("换头像", (useCoupon) {
                          if (useCoupon) {
                            showPublicNetWorkProgressDialog();
                            doHttpUpdateHead(true);
                            ssReportSSEEvent('Ad_free_suc', parameters: {
                              'advertising_name':
                                  changeType == 0 ? '换头像套图' : '换头像上传',
                              'number_remaining':
                                  '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
                            });
                          } else {
                            ssReportSSEEvent('ad_request_user', parameters: {
                              'advertising_name':
                                  changeType == 0 ? '换头像套图' : '换头像上传',
                              'advertising_type': '激励广告'
                            });
                            AdUtils.showAdWithExtra(
                                changeType == 0 ? '换头像套图' : '换头像上传', (model) {
                              showPublicNetWorkProgressDialog();
                              doHttpUpdateHead(true);
                            }, (code, msg) {});
                          }
                        });
                      }.myThrottle(milliseconds: 3000),
                      child: Container(
                        width: 150.w,
                        height: 55.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/head_save_btn_y_f.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/head_save_sp.webp',
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(
                              width: 4.w,
                            ),
                            Text(
                              '小视频保存${changeType == 0 ? '头像' : ''}',
                              style: TextStyle(
                                fontSize: 12.sp,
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
                        if (globalStoreData.fishCount.value < needNumber) {
                          MyToastUtil.showFormalToast('小鱼干不足，快去做任务赚鱼干吧');
                        } else {
                          doHttpSpendFish();
                        }
                      }.myThrottle(milliseconds: 3000),
                      child: Container(
                        width: 150.w,
                        height: 55.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/head_save_btn_y_h.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/head_save_yg.webp',
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(
                              width: 4.w,
                            ),
                            Text(
                              '$needNumber保存${changeType == 0 ? '头像' : ''}',
                              style: TextStyle(
                                fontSize: 12.sp,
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
          Visibility(
            visible: changeType == 0,
            child: Positioned(
              right: 34,
              bottom: 94,
              child: GestureDetector(
                child: Image.asset(
                  'assets/images/head_save_down.webp',
                  width: 54.w,
                  height: 54.w,
                  fit: BoxFit.fill,
                ),
                onTap: () {
                  onSaveNetWorkImg();
                },
              ),
            ),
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
            preventDuplicates: false, arguments: {"entranceName": "保存头像弹窗"});
      },
    );
  }

  /// 消耗鱼干
  doHttpSpendFish() async {
    final netData = await Api.post((client) {
      return client.spendFish(
          needNumber, changeType == 0 ? '官方头像修改' : '自定义头像修改');
    }).catchError((e) {
      if (e is RequestFailException) {
        if (e.msg == '小鱼干不足') {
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
        "change_reason": "保存头像",
        "change_name": "小鱼干",
        "change_type": "消耗",
        "change_number": needNumber,
      });
      await userCenter.modifyFish(fish);
      doHttpUpdateHead(false);
    }
  }

  /// 修改头像
  /// isAd：是否是看广告修改
  doHttpUpdateHead(bool isAd) {
    switch (changeType) {
      case 0:
        Api.post((client) {
          return client.updateHead(headUrl);
        }).then((result) async {
          Future.delayed(const Duration(milliseconds: 1000), () {
            if (isAd) closePublicNetWorkProgressDialog();
            ssReportSSEEvent("head_suc",
                parameters: {"type": "换头像套图", "way": isAd ? "广告" : "小鱼干"});
            ssReportSSEEvent("ad_award_get",
                parameters: {"advertising_name": "换头像套图", "award": "解锁功能"});
            Get.find<UserManager>().updateUserinfo();
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_SAVE_HEAD_SUCCESS);
            widget.onUpClick();
            Get.back();
          });
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
        break;
      case 1:
        Api.post((client) {
          return client.updateCustomHead(headUrl);
        }).then((result) async {
          Future.delayed(const Duration(milliseconds: 1000), () {
            if (isAd) closePublicNetWorkProgressDialog();
            ssReportSSEEvent("head_suc",
                parameters: {"type": "换头像上传", "way": isAd ? "广告" : "小鱼干"});
            ssReportSSEEvent("ad_award_get",
                parameters: {"advertising_name": "换头像上传", "award": "解锁功能"});
            Get.find<UserManager>().updateUserinfo();
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_SAVE_HEAD_SUCCESS);
            widget.onUpClick();
            Get.back();
          });
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
        break;
    }
  }

  /// 保存网络图片到相册
  onSaveNetWorkImg() async {
    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        SaveToAlbum.saveNetworkImg(headUrl, "保存成功，快更换头像吧~",
            onComplete: (success, e) {
          Get.back();
        });
        return;
      }
      final permissionResult1 =
          await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        SaveToAlbum.saveNetworkImg(headUrl, "保存成功，快更换头像吧~",
            onComplete: (success, e) {
          Get.back();
        });
        return;
      }
    } else {
      Permission permission;
      final deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        permission = Permission.photos;
      } else {
        permission = Permission.storage;
      }

      showPublicPermissionDialog(
          Get.context!, '“Mika”想访问你的相册以用于下载头像', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        SaveToAlbum.saveNetworkImg(headUrl, "保存成功，快更换头像吧~",
            onComplete: (success, e) {
          Get.back();
        });
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于下载头像', '不允许', '去设置', true, () {},
              () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }
          }).then((_) {
            closePublicPermissionDialog();
          });
        } else {
          closePublicPermissionDialog();
          MyToastUtil.showFormalToast('获取权限失败辣~');
        }
      }
    }
  }
}
