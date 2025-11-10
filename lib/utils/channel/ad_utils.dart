import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../dialog/public_dialog.dart';
import '../../pigeon/ad_service.dart';
import '../Analytics.dart';

/// 广告工具类
class AdUtils extends AdCallback {
  // 广告服务实例
  final AdInterface _adService = AdInterface();

  factory AdUtils() => _getInstance();

  static AdUtils get instance => _getInstance();

  static AdUtils? _instance = null;

  static AdUtils _getInstance() {
    _instance ??= AdUtils._internal();
    AdCallback.setUp(_instance);
    return _instance!;
  }

  AdUtils._internal();

  ///广告位id 分ios和android 加计算属性 "103402855"
  static String get adCodeId {
    if (Platform.isIOS) {
      return "103407426";
    }
    return "103620905";
  }

  ///开屏广告位id 分ios和android
  static String get splashAdCode {
    if (Platform.isIOS) {
      return "103570977";
    }
    return "103568082";
  }

  static Function(AdModel? model)? mSuccess;
  static void Function(int? code, String? message)? mFail;

  static showAdWithExtra(String source, Function(AdModel? model) success,
      void Function(int? code, String? message) fail) async {
    mSuccess = success;
    mFail = fail;
    showPublicNetWorkProgressDialog();
    try {
      await instance._adService.showAd(AdModel(adId: adCodeId, extra: {
        "advertising_name": source,
        "advertising_type": "激励",
        "advertising_gromore_id": adCodeId,
      }));
    } catch (e) {
      if (kDebugMode) {
        print('展示广告失败: $e');
      }
      fail?.call(0, "展示广告失败");
    }
  }

  static showSplashAd(
      Function(AdModel? model) success, Function(int? code, String? message) fail) async {
    mSuccess = success;
    mFail = fail;
    try {
      await instance._adService
          .showAd(AdModel(adId: splashAdCode, adType: 1, extra: {
        "advertising_name": "开屏",
        "advertising_type": "开屏",
        "advertising_gromore_id": splashAdCode,
      }));
    } catch (e) {
      if (kDebugMode) {
        print('展示广告失败: $e');
      }
      fail?.call(0, "展示广告失败");
    }
  }

  @override
  void onClose(bool isReward, AdModel adModel) {
    if (isReward) {
      ssReport("ad_reward_get", adModel);
      mSuccess?.call(adModel);
    } else {
      mFail?.call(0, "广告关闭");
    }

    ssReport("ad_close", adModel);
    print("广告回调setOnClose:${isReward}  ${jsonEncode(adModel.extra)}");
  }

  @override
  void onLoadError(AdErrorModel error) {
    mFail?.call(error.errorCode, error.errorMessage);
    closePublicNetWorkProgressDialog();
    print("广告回调onLoadError:}");
    final par = <String, Object>{};
    if (error.adModel?.extra != null) {
      par.addAll(error.adModel!.extra!);
    }
    par["errorCode"] = error.errorCode ?? 0;

    par["errorType"] = error.errorMessage ?? 0;

    ssReportSSEEvent("ad_error", parameters: par);
  }

  @override
  void onLoadSuccess(AdModel adModel) {
    print("广告回调onLoadSuccess:}");
  }

  @override
  void onReward(AdModel adModel) {
    print("广告回调onReward}");
  }

  @override
  void onShowError(AdErrorModel error) {
    print("广告回调onShowError}");
    final par = <String, Object>{};
    if (error.adModel?.extra != null) {
      par.addAll(error.adModel!.extra!);
    }
    par["errorCode"] = error.errorCode ?? 0;

    par["errorType"] = error.errorMessage ?? 0;

    ssReportSSEEvent("ad_error", parameters: par);
    mFail?.call(error.errorCode, error.errorMessage);
  }

  @override
  void onShowSuccess(AdModel adModel) {
    print("广告回调onShowSuccess}");
    ssReport("ad_impStart", adModel);
    closePublicNetWorkProgressDialog();
  }

  @override
  void onSkip(AdModel adModel) {
    print("广告回调onSkip}");
    mFail?.call(100, "用户点击跳过");
  }

  @override
  void onClick(AdModel adModel) {
    print("广告回调}onClick");
    ssReport("ad_impClick", adModel);
  }

  ssReport(String name, AdModel adModel) {
    ssReportSSEEvent(name, parameters: adModel.extra);
  }
}
