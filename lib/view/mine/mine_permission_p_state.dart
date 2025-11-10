import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class MinePermissionPState {
  MinePermissionPState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  /// 权限状态，0未知 1允许 2拒绝 3永久拒绝
  // 相机
  var cameraIntStatus = 0.obs;
  // 相册
  var photosIntStatus = 0.obs;
  // 通知
  var notificationIntStatus = 0.obs;
  // 麦克风
  var microphoneIntStatus = 0.obs;
}
