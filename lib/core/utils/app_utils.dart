import 'dart:io';

import 'package:appinfo/appinfo.dart';

class AppUtils {
  static late Map _appinfo;

  static updateAppInfo() async {
    final info = await Appinfo().getAppInfo();
    _appinfo = info;
  }

  static String getAppId() {
    String ret = _appinfo[Appinfo.appid];
    if (ret.isEmpty) {
      if (Platform.isAndroid) {
        ret = "com.hankaya.mika";
      } else if (Platform.isIOS) {
        ret = "com.haokanya.mika";
      }
    }
    return ret;
  }

  static String getVersion() {
    return _appinfo[Appinfo.version] ?? '';
  }

  static String getVersionName() {
    return _appinfo[Appinfo.versionName] ?? '';
  }

  static String getIdfv() {
    return _appinfo[Appinfo.idfv] ?? '';
  }

  static String getIdfa() {
    return _appinfo[Appinfo.idfa] ?? '';
  }

  static String getOaid() {
    return _appinfo[Appinfo.oaid] ?? '';
  }

  static String getChannel() {
    return _appinfo[Appinfo.channel] ?? 'default_flutter';
  }

  static String getDeviceId() {
    if (Platform.isAndroid) {
      return getAndroidId();
    }
    return _appinfo[Appinfo.deviceId] ?? '';
  }

  static String getAndroidId() {
    return _appinfo[Appinfo.androidId] ?? '';
  }

  //设备型号
  static String getPhoneModel() {
    return _appinfo[Appinfo.model] ?? '';
  }

  static bool getSupportWx() {
    return _appinfo[Appinfo.supportWx] == 'true';
    // return _appinfo[Appinfo.supportWx] ?? '';
  }
}
