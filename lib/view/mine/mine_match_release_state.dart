import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';

class MineMatchReleaseState {
  MineMatchReleaseState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  var inputText = ''.obs;

  UserBean? oldUser;
}
