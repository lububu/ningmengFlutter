import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/main/scene.dart';

///房间
class RoomPreviewWidget extends StatefulWidget {
  Room room;

  RoomPreviewWidget(this.room, {super.key});

  @override
  State<StatefulWidget> createState() => RoomPreviewState();
}

class RoomPreviewState extends State<RoomPreviewWidget> {
  RoomPreviewState();

  @override
  void initState() {
    super.initState();
  }

  Room getRoom() {
    return widget.room;
  }

  @override
  Widget build(BuildContext context) {
    final room = getRoom();
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = max(constraints.maxHeight /room.height.w , constraints.maxWidth /room.width.w ) ;
        return Transform.scale(
          scale: scale,
          child: UnconstrainedBox(
            child: SizedBox(
                width: room.width.w,
                height: room.height.w, // 固定高度
                child: Stack(
                  children: buildRoles(),
                )),
          ),
        );
      },
    );

  }

  ///创建房间里的角色
  List<Widget> buildRoles() {
    final room = getRoom();
    if (room == null) {
      return [const SizedBox()];
    }
    final list = <Widget>[];
    final roles = room.roles;

    final items = roles.map((role) {
      if (role.type == "100") {
        return Container(
            alignment: Alignment.bottomCenter,
            margin: EdgeInsets.only(bottom: 100.w),
            child: _buildRole(role, room));
      }
      return Positioned(
          left: role.x.w, top: role.y.w, child: _buildRole(role, room));
    });
    list.addAll(items);

    return list;
  }

  Widget _buildRole(Furniture role, Room room) {
    return buildRole(
      role,
      room: room,
    );
  }
}
