
import 'appinfo_platform_interface.dart';

class Appinfo {

  static const String appid = '_appid';

  static const String version = '_version';

  static const String versionName = '_version_name';

  static const String model = '_model';//机型

  static const String idfv = '_idfv';

  static const String idfa = '_idfa';

  static const String oaid = '_oaid';

  static const String androidId = '_android_id';

  static const String channel = '_channel';

  static const String deviceId = '_device_id';

  static const String supportWx = '_support_wx';

  Future<Map> getAppInfo() {
    return AppinfoPlatform.instance.getAppInfo();
  }
}
