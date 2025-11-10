import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/mine_a_base_logic.dart';

import 'package:mika/view/mine/mine_permission_p_state.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/utils/my_sp_util.dart';

class MinePermissionPLogic extends MineBaseGetxContrller {
  final MinePermissionPState state = MinePermissionPState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    //调用权限状态
    seekPermission();
  }

  //进入页面 先查看各种的权限的状态
  Future<void> seekPermission() async {
    PermissionStatus cameraStatus = await Permission.camera.status;
    PermissionStatus photosStatus = await Permission.photos.status;
    PermissionStatus notificationStatus = await Permission.notification.status;
    PermissionStatus microphoneStatus = await Permission.microphone.status;

    switch (cameraStatus) {
      case PermissionStatus.denied:
        state.cameraIntStatus.value = 2;
      case PermissionStatus.granted:
        state.cameraIntStatus.value = 1;
      case PermissionStatus.permanentlyDenied:
        state.cameraIntStatus.value = 3;
        break;
      default:
        state.cameraIntStatus.value = 2;
    }

    switch (photosStatus) {
      case PermissionStatus.denied:
        state.photosIntStatus.value = 2;
      case PermissionStatus.granted:
        state.photosIntStatus.value = 1;
      case PermissionStatus.permanentlyDenied:
        state.photosIntStatus.value = 3;
        break;
      default:
        state.photosIntStatus.value = 2;
    }

    switch (notificationStatus) {
      case PermissionStatus.denied:
        state.notificationIntStatus.value = 2;
      case PermissionStatus.granted:
        state.notificationIntStatus.value = 1;
      case PermissionStatus.permanentlyDenied:
        state.notificationIntStatus.value = 3;
        break;
      default:
        state.notificationIntStatus.value = 2;
    }

    switch (microphoneStatus) {
      case PermissionStatus.denied:
        state.microphoneIntStatus.value = 2;
      case PermissionStatus.granted:
        state.microphoneIntStatus.value = 1;
      case PermissionStatus.permanentlyDenied:
        state.microphoneIntStatus.value = 3;
        break;
      default:
        state.microphoneIntStatus.value = 2;
    }
  }
}
