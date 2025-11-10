import 'package:flutter/material.dart';
import 'package:flutter_baidu_mapapi_map/flutter_baidu_mapapi_map.dart';
import 'package:get/get.dart';

import 'logic.dart';
import 'state.dart';

class MapPage extends StatelessWidget {
  MapPage({Key? key}) : super(key: key);

  final MapPageLogic logic = Get.put(MapPageLogic());
  final MapPageState state = Get.find<MapPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        BMFMapWidget(
          onBMFMapCreated: (controller) {
            // 地图创建回调
            print("地图创建成功");
          },
          mapOptions: logic.mapOptions,
        ),
        TextButton(
            onPressed: () {
              logic.requestLocationPermission();
            },
            child: Container(
              child: Text("定位权限"),
            ))
      ]),
    );
  }
}
