import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_baidu_mapapi_base/flutter_baidu_mapapi_base.dart';
import 'package:flutter_baidu_mapapi_map/flutter_baidu_mapapi_map.dart';
import 'package:get/get.dart';
import 'package:mika/core/permission/permission_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:permission_handler/permission_handler.dart';

import 'state.dart';

class MapPageLogic extends GetxController {
  final MapPageState state = MapPageState();
  late BMFMapOptions mapOptions;

  @override
  void onInit() {
    super.onInit();
    BMFMapSDK.setApiKeyAndCoordType(
        "VathdRue2aBDjkky43Wuj5ktoViLOYEk", BMF_COORD_TYPE.GPS);
    mapOptions = BMFMapOptions(
        center: BMFCoordinate(39.917215, 116.380341),
        zoomLevel: 12,
        mapPadding: BMFEdgeInsets(left: 30, top: 0, right: 30, bottom: 0));
  }

  requestLocationPermission() async {
    if (Platform.isIOS) {
      final permissionResult =
      await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {

        return;
      }

    }else{
      Permission permission1 = Permission.location;
      Permission permission2 = Permission.locationAlways;
      Permission permission3 = Permission.locationWhenInUse;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission1,
      );

     MyToastUtil.showFormalToast("获取了权限:${isGranted}");
    }
  }
}
