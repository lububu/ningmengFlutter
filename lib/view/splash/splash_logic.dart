// import 'dart:ffi';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/app_config.dart';
import 'package:mika/core/utils/app_utils.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../../constant/ColorUtil.dart';
import '../../core/permission/permission_util.dart';
import '../../core/utils/my_toast_util.dart';
import '../../dialog/privacy_again_dialog.dart';
import '../../dialog/privacy_dialog.dart';
import '../../dialog/public_dialog.dart';
import '../../route/Routes.dart';
import '../../utils/channel/method_channel_util.dart';
import '../../utils/text_input_limit.dart';
import 'splash_state.dart';

class SplashLogic extends GetxController with SingleGetTickerProviderMixin {
  final SplashState state = SplashState();
  final userCenter = Get.find<UserManager>();
  var startTime = 0;
  final minTime = const Duration(milliseconds: 3500).inMilliseconds;

  @override
  void onInit() {
    super.onInit();

    startTime = DateTime.now().millisecondsSinceEpoch;

    final isMusicBg = MySPUtil.get("is_music_bg");
    final isMusicSound = MySPUtil.get("is_music_sound");
    final isRecommend = MySPUtil.get("is_recommend");
    if (isMusicBg == null) {
      MySPUtil.set("is_music_bg", true);
    }
    if (isMusicSound == null) {
      MySPUtil.set("is_music_sound", true);
    }
    if (isRecommend == null) {
      MySPUtil.set("is_recommend", true);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (MySPUtil.get<bool>("is_agree_privacy") == true) {
        _agreePrivacy();
      } else {
        showPrivacyDialog();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
  }

  _agreePrivacy() async {
    MySPUtil.set("is_agree_privacy", true);
    AdUtil.agreePrivacy(true);
    await App.initApp();
    ssUserSetOnce({"first_install_channel": AppUtils.getChannel()});
    ssUserSetOnce({
      "first_appopen_time": DateTime.now().millisecondsSinceEpoch,
    });
    ssUserSet({"last_appopen_time": DateTime.now().millisecondsSinceEpoch});

    ssUserSetOnce({
      "first_appopen_time_string":
          Jiffy.now().format(pattern: 'yyyy-MM-dd HH:mm:ss')
    });
    ssUserSet({
      "last_appopen_time_string":
          Jiffy.now().format(pattern: 'yyyy-MM-dd HH:mm:ss')
    });

    ssUserSet({"install_channel": AppUtils.getChannel()});
    TDAnalytics.getSuperProperties();
    ssUserSet({"device_id": AppUtils.getDeviceId()});
    TDAnalytics.getPresetProperties().then((v) {
      final os = v?["#os"] ?? "";
      final device_type = v?["#device_type"] ?? "";
      ssUserSet({"user_phone": device_type});
      ssUserSet({"user_os": os});
      ssSuperProperties({"user_phone": device_type});
      ssSuperProperties({"user_os": os});
    });

    ssUserSet({"user_model": AppUtils.getPhoneModel()});
    ssUserSet({"app_version": AppUtils.getVersionName()});

    ssSuperProperties({"device_id": AppUtils.getDeviceId()});

    ssSuperProperties({"user_model": AppUtils.getPhoneModel()});
    ssSuperProperties({"app_version": AppUtils.getVersion()});

    ssReportFirstSSEEvent("first_device_add");

    final openDay = MySPUtil.get<String>("last_open_time");
    String formatted1 =
        DateFormat('yyyy-MM-dd').format(DateTime.now()); // 2025-05-22 15:22:35

    if (openDay != formatted1) {
      MySPUtil.set("last_open_time", formatted1);
      ssUserAdd({"total_login_days": 1});
    }
    AppConfig.firstInstallDate;

    userCenter.requestMikaLevelUpConfigs();
    if (!userCenter.isLogin()) {
      final time =
          minTime - (DateTime.now().millisecondsSinceEpoch - startTime);
      if (time > 0) {
        Future.delayed(Duration(milliseconds: time), () {
          Get.offNamed(Routes.login);
        });
      } else {
        Get.offNamed(Routes.login);
      }
      return;
    }
    final isBindInfo = userCenter.user?.isBindInfo() == true;
    final splashOpenChannel =
        globalStoreData.globalConfig.value?.splashOpenChannel;
    final canShowAd = (splashOpenChannel?.contains("all") == true) ||
        (splashOpenChannel?.contains(AppUtils.getChannel()) == true);
    final showAd = canShowAd &&
        isBindInfo &&
        (globalStoreData.mProperty.value?.isVip() != true);
    if (showAd) {
      state.showLogo.value = true;
    } else {
      state.showLottie.value = true;
    }

    userCenter.syncAllData(updateUserInfo: true);

    skipAdTipAnimation();
    if (showAd) {
      AdUtils.showSplashAd((model) {
        _toNext();
      }, (code, msg) {
        _toNext();
      });
      return;
    }
    _toNext();
  }

  _toNext() {
    final isBindInfo = userCenter.user?.isBindInfo() == true;
    final time = minTime - (DateTime.now().millisecondsSinceEpoch - startTime);
    if (time > 0) {
      Future.delayed(Duration(milliseconds: time), () {
        if (isBindInfo) {
          Get.offNamed(Routes.home);
        } else {
          Get.offNamed(Routes.information);
        }
      });
    } else {
      if (isBindInfo) {
        Get.offNamed(Routes.home);
      } else {
        Get.offNamed(Routes.information);
      }
    }
  }

  void showPrivacyDialog() {
    showGeneralDialog(
      // 替换原来的showDialog
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      transitionDuration: const Duration(milliseconds: 540),
      // 动画时长
      pageBuilder: (context, animation, secondaryAnimation) {
        return PopScope(
          canPop: false,
          child: PrivacyDialog(
            onCancel: () {
              Get.back();
              Future.delayed(const Duration(milliseconds: 540), () {
                showGeneralDialog(
                  context: Get.context!,
                  barrierColor: ColorUtil.color_70A0A0A0,
                  barrierDismissible: false,
                  transitionDuration: const Duration(milliseconds: 540),
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return PopScope(
                      canPop: false,
                      child: PrivacyDgainDialog(
                        onCancel: () {
                          Get.back();
                          Future.delayed(const Duration(milliseconds: 540), () {
                            Get.offNamed(Routes.browse);
                          });
                        },
                        onConfirm: _agreePrivacy,
                      ),
                    );
                  },
                  transitionBuilder:
                      (context, animation, secondaryAnimation, child) {
                    // 渐显渐隐动画
                    return FadeTransition(
                      opacity: CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOut,
                      ),
                      child: child,
                    );
                  },
                );
              });
            },
            onConfirm: () async {
              Permission permission = Permission.notification;
              if (Platform.isIOS) {
                await PermissionUtil.invokePermission(permission);
                _agree();
              } else {
                showPublicPermissionDialog(
                    Get.context!,
                    '“Mika”获取你的通知权限以用于闺蜜动态提醒、纪念日提醒功能',
                    '',
                    '',
                    false,
                    () {},
                    () {});

                int permissionMilliseconds = 0;
                final isGranted = await PermissionUtil.timeInvokePermission(
                  permission,
                  onTime: (time) => permissionMilliseconds = time,
                );
                if (isGranted) {
                  closePublicPermissionDialog();
                  _agree();
                } else {
                  if (permissionMilliseconds < 500) {
                    showPublicPermissionDialog(
                        Get.context!,
                        '“Mika”获取你的通知权限以用于闺蜜动态提醒、纪念日提醒功能',
                        '不允许',
                        '去设置',
                        true, () {
                      closePublicPermissionDialog();
                      _agree();
                    }, () {
                      if (Platform.isIOS) {
                        SettingManager.openAppSettings();
                      } else if (Platform.isAndroid) {
                        openAppSettings();
                      }
                      closePublicPermissionDialog();
                      _agree();
                    });
                  } else {
                    closePublicPermissionDialog();
                    _agree();
                    MyToastUtil.showFormalToast('获取权限失败辣~');
                  }
                }
              }
            },
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        // 创建滑动动画
        final slideAnimation = Tween<Offset>(
          begin: const Offset(0, 1), // 从底部开始
          end: Offset.zero, // 滑动到正常位置
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ));

        // 组合滑动和淡入效果
        return SlideTransition(
          position: slideAnimation,
          child: child,
        );
      },
    );
  }

  _agree() {
    Get.back();
    Future.delayed(const Duration(milliseconds: 200), () {
      _agreePrivacy();
    });
  }

  /// 跳过广告提示右移出动画
  skipAdTipAnimation() async {
    if (globalStoreData.mProperty.value?.isVip() != true) {
      return;
    }
    final openDay = MySPUtil.get<String>("last_open_time_for_vip_tips");
    final tidy = Jiffy.now().format(pattern: "yyyy-MM-dd");
    if (openDay == tidy) {
      return;
    }
    MySPUtil.set("last_open_time_for_vip_tips", tidy);
    state.chanShowVipJump.value = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      state.isStartRemoveAd.value = false;
      await Future.delayed(const Duration(milliseconds: 2000));
      state.isStartRemoveAd.value = true;
    });
  }
}
