import 'package:get/get.dart';

import '../../bean/version_bean.dart';

class MineInfoState {
  MineInfoState() {
    ///Initialize variables
  }

  /// 信息类型
  /// 0：个人信息
  /// 1：闺蜜信息
  var infoType = 0.obs;

  /// 头像
  var head = "".obs;

  /// 姓名
  var name = "".obs;

  /// 性别
  var sex = "".obs;

  /// 生日
  var birthday = "".obs;

  /// 星座
  var constellation = "".obs;

  /// ID
  var code = "".obs;

  /// 登录方式
  var loginTypeStr = "".obs;

  /// 版本号
  var versionCode = 0.obs;

  /// 版本名称
  var versionName = "".obs;

  /// 新版本号
  var versionNewCode = 0.obs;

  /// 新版本更新类型
  var isforce = false.obs;

  /// 新版本文案
  var upContent = "".obs;

}
