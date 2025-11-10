import 'dart:io';

import 'package:get/get.dart';
import 'package:mika/route/Routes.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';

import '../../dialog/public_dialog.dart';
import 'bean/advertisement_result_bean.dart';

/// 成功
typedef SuccessCallback = void Function(AdvertisementResultBean result);

/// 跳过
typedef SkipCallback = void Function();

/// 失败
typedef FailCallback = void Function(String result);

typedef AdSuccessRewardCallback = void Function();
typedef AdCallback = void Function(int code, String msg);

class AdUtil {
  ///成功获得奖励
  static int RESULT_CODE_SUCCESS = 0;

  ///跳过广告
  static int RESULT_CODE_JUMP = 100;

  ///广告请求失败
  static int RESULT_CODE_FAIL = 108;

  ///广告位id 分ios和android 加计算属性
  static String get adCodeId {
    if (Platform.isIOS) {
      return "103407426";
    }
    return "103402855";
  }

  ///@param successCallback 成功获得奖励后回调
  ///@param failCallback 没有获得奖励回调，包括了跳过，失败回调
  static Future<void> toAdvertisementMethodChannelNew(String codeId,
      AdSuccessRewardCallback successCallback, AdCallback failCallback) async {
    showPublicNetWorkProgressDialog();
    if (codeId.isEmpty) {
      Get.back();
      failCallback(100, "请传入代码位id");
      return;
    }

    final parameterMap = {"codeId": codeId};

    final result = await PluginTtadPlatform.instance.getTTADInfo(parameterMap);
    if (result["code"] == 0) {
      Get.back();
      successCallback();
    } else {
      Get.back();
      failCallback(result["code"] ?? 100, result["msg"] ?? "");
    }
  }

  static Future<void> agreePrivacy(bool agree) async {
    final result = await PluginTtadPlatform.instance.agreePrivacy(agree);
  }

  static Future<void> appIconBadgeNumber(int count) async {
    final result = await PluginTtadPlatform.instance.appIconBadgeNumber(count);
  }
}
