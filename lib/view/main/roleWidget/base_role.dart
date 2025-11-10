import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/main/bean/store_data.dart';

import '../main/logic.dart';
import '../room.dart';

abstract class BaseRoleWidget extends StatelessWidget {
  final Furniture role;
  final Room? room;
  BaseRoleWidget({key,required this.role, this.room}): super(key: key);

  @override
  Widget build(BuildContext context) {
    if (role.mirrorChanged) {
      return Transform(
        alignment: Alignment.center,
        transformHitTests: true, // 默认true，可省略
        transform: Matrix4.identity()
          ..scale(-1.0, 1.0), // 同 Matrix4.diagonal3Values
        child: buildRoleWidget(),
      );
    }
    return buildRoleWidget();
  }

  Widget buildRoleWidget();
}
