import 'package:get/get.dart';

class MineLogOutUserState {
  MineLogOutUserState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  //是否同意协议
  var isAgree = false.obs;
  //按钮倒计时参数
  var btnTime = 20.obs;
}
