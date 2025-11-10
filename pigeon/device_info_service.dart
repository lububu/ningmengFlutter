import 'package:pigeon/pigeon.dart';

class DeviceInfoModel {
  /// 系统版本
  String? osVersion;

  /// 手机型号
  String? model;

  String? androidId;

  String? oaid;
  String? idfa;
  String? idfv;
  String? appid;

  String? channel;

  String? versionName;

  String? versionCode;
}

@HostApi()
abstract class DeviceInfoService {
  DeviceInfoModel getDeviceInfo();

}
