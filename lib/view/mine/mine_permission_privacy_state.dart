import 'package:get/get.dart';

class MinePermissionsState {
  MinePermissionsState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  var isIOS = false.obs;

  /// 个性化推荐是否开启
  var isRecommend = true.obs;
}
