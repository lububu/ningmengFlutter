import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/point.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/main/scene.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:mika/view/weeklyContest/decoration/scene/SceneLogic.dart';
import 'package:mika/view/weeklyContest/decoration/scene/scene_state.dart';

class SceneForWeeklyView extends StatefulWidget {
  SceneLogic sceneLogic;

  SceneForWeeklyView(this.sceneLogic);

  @override
  State<StatefulWidget> createState() {
    return SceneForWeeklyViewState(sceneLogic);
  }
}

class SceneForWeeklyViewState extends State<SceneForWeeklyView> {
  SceneForWeeklyViewState(this.sceneLogic);

  SceneLogic sceneLogic;
  late SceneState state;

  @override
  void initState() {
    super.initState();
    state = sceneLogic.state;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Obx(() {
        return Stack(
          key: state.listKey,
          children: [

            AnimatedScale(
              scale: 1,
              duration: const Duration(milliseconds: 500),
              child: ListView.builder(
                reverse: true,
                padding: EdgeInsets.zero,
                itemCount: state.mDecorationData.length,
                controller: state.scrollController,
                // 添加 physics 属性来限制滑动边界
                physics: const ClampingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  final room = state.mDecorationData.elementAt(index);
                  return RoomForWeeklyWidget(
                    index,
                    sceneLogic,
                    key: state.getRoomKey(room.id.toString()),
                  );
                },
                // children: buildRealRoom(),
              ),
            ),
            _buildEditGroup(),
            if (state.showUnlockRoomAnimation.value)
              Container(
                color: Colors.transparent,
              )
          ],
        );
      }),
    );
  }

  //根据controller中state的inEditFurniture数据
  _buildEditGroup() {
    if (state.inEditFurniture.value != null) {
      if (!(state.inEditFurniture.value?.justReplace() ?? false)) {
        return _buildNormalEdit();
      }
    }
    return const SizedBox();
  }

  Stack _buildNormalEdit() {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => sceneLogic.exitRoleClick(),
          child: Container(
            color: Colors.transparent,
          ),
        ),
        Positioned(
            left: (state.editGlobalPosition.value?.x ?? 0) - 14,
            top: (state.editGlobalPosition.value?.y ?? 0) - 14,
            child: Builder(
                builder: (context) => Draggable(
                    //拖拽处理
                    child: _buildEditRole(),
                    onDragEnd: (details) {
                      //获取context
                      sceneLogic.onDragEnd(details);
                    },
                    onDragStarted: () {
                      sceneLogic.editPosition = PointDouble(0.0, 0.0);
                    },
                    onDragUpdate: (details) {
                      sceneLogic.onDrag(context, details);
                    },
                    childWhenDragging: Container(),
                    feedback: _buildEditRole())))
      ],
    );
  }

  ///编辑时拖动的widget
  _buildEditRole() {
    return Stack(
      children: [
        Container(
            padding: const EdgeInsets.all(8),
            child: Obx(() => Container(
                  padding: const EdgeInsets.all(6),
                  decoration: DashDecoration(
                      color: state.canSave.value
                          ? const Color(0x73B2E5BD)
                          : const Color(0x6BFF9090),
                      lineColor: state.canSave.value
                          ? const Color(0xFF9BB77B)
                          : const Color(0xFFFDA1A1),
                      strokeWidth: 1.5,
                      radius: const Radius.circular(16),
                      pointWidth: 6,
                      step: 6,
                      span: 6),
                  child: Container(
                    key: state.editKey,
                    child: Opacity(
                      opacity:
                          (state.inEditFurniture.value?.type == "3") ? 0.5 : 1,
                      child: buildRole(
                        state.inEditFurniture.value!,
                      ),
                    ),
                  ),
                ))),
        if (state.inEditFurniture.value?.isEditable == true)
          Positioned(
              left: 0,
              top: 0,
              child: GestureDetector(
                onTap: () => sceneLogic.deleteRoleClick(),
                child: Image.asset(assetPath("furniture_delete_icon.png")),
              )),
        if (state.inEditFurniture.value?.mirrorChangAble == true)
          Positioned(
              right: 0,
              top: 0,
              child: GestureDetector(
                onTap: () => sceneLogic.mirrorRoleClick(),
                child: Image.asset(assetPath("furniture_rotate_icon.png")),
              ))
      ],
    );
  }
}

///房间
class RoomForWeeklyWidget extends StatefulWidget {
  int index;
  SceneLogic mainPageLogic;

  RoomForWeeklyWidget(this.index, this.mainPageLogic, {super.key});

  @override
  State<StatefulWidget> createState() => RoomForWeeklyWidgetState(index, mainPageLogic);
}

class RoomForWeeklyWidgetState extends State<RoomForWeeklyWidget> {
  int index;
  SceneLogic mainPageLogic;

  RoomForWeeklyWidgetState(this.index, this.mainPageLogic);

  @override
  void initState() {
    super.initState();
  }

  Room? getRoom() {
    return mainPageLogic.state.mDecorationData.elementAtOrNull(index);
  }

  @override
  Widget build(BuildContext context) {
    final room = getRoom();
    return SizedBox(
        width: room?.width.w,
        height: room?.height.w, // 固定高度
        child: Obx(() => Stack(
              children: buildRoles(),
            )));
  }

  ///创建房间里的角色
  List<Widget> buildRoles() {
    final room = getRoom();
    if (room == null) {
      return [const SizedBox()];
    }
    final list = <Widget>[];
    final roles = mainPageLogic.state.mDecorationData.elementAt(index).roles;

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
    if (mainPageLogic.state.inReplaceFurniture.value != null) {
      final replaceEditRole = mainPageLogic.state.inReplaceFurniture.value;
      for (var role in roles) {
        if ((role.justReplace()) && replaceEditRole!.type == role.type) {
          final editItem = Positioned(
              left: role.x.w,
              top: role.y.w,
              child: Container(
                alignment: Alignment.center,
                width: role.width.w,
                height: role.height.w,
                child: GestureDetector(
                  onTap: () {
                    final ro = getRoom();
                    if (ro != null) {
                      mainPageLogic.replaceRole(ro, role, replaceEditRole);
                    }
                  },
                  child: Container(
                      child: Image.asset(
                          width: 40.w,
                          height: 49.w,
                          fit: BoxFit.fill,
                          assetPath((replaceEditRole.id == role.id)
                              ? "furniture_replace_disable.webp"
                              : "furniture_replace_enable.webp"))),
                ),
              ));
          list.add(editItem);
        }
      }
    }

    return list;
  }

  Widget _buildRole(Furniture role, Room room) {
    ///mika不可编辑
    if (mainPageLogic.state.inEdit.value && role.type == "100") {
      return const SizedBox();
    }
    var opacity = 1.0;

    var editRoll = mainPageLogic.state.inEditFurniture.value;
    if (editRoll != null) {
      ///编辑地饰时，需要半透明显示其他物品
      opacity = (!role.justReplace() && editRoll.type == "3") ? 0.5 : 1;
    }
    Widget roleWidget = Builder(builder: (context) {
      return GestureDetector(
        onTap: () => mainPageLogic.onRoleClick(context, role, room),
        child: (mainPageLogic.state.inEditFurniture.value == role)
            ? const SizedBox()
            : buildRole(
                role,
                room: room,
              ),
      );
    });

    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: opacity,
          child: roleWidget,
        ),
      ],
    );
  }
}
