import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/point.dart';
import 'package:mika/core/audio/audio_player_util.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/weeklyContest/decoration/scene/scene_for_weekly.dart';
import 'package:mika/view/weeklyContest/decoration/scene/scene_state.dart';

import '../../../../utils/utils.dart';

class SceneLogic {
  SceneState state = SceneState();

  Timer? _autoScrollTimer;
  var isFurnitureIsLoaded = false;
  StreamSubscription? _autoScrollSubscription;

  SceneLogic() {
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.screenHeight.value = MediaQuery.of(Get.context!).size.height;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    _autoScrollSubscription =
        globalStoreData.mUserInfoState.mAllFurniture.listen((v) {
      copyAllFurniture();
    });
    state.parentCates.value = globalStoreData.mUserInfoState.parentCates;
  }

  copyAllFurniture() {
    final allFurniture = globalStoreData.mUserInfoState.mAllFurniture.value;
    final list =
        allFurniture.map((e) => Furniture.fromJson(e.toJson())).toList();
    state.mAllFurniture.clear();
    state.mAllFurniture.addAll(list);
  }

  dispose() {
    _autoScrollSubscription?.cancel();
  }

  ///替换一个只可替换物品
  ///@param room 房间
  ///@param sourceRole 原始角色
  ///@param newRole 新的角色
  replaceRole(Room room, Furniture sourceRole, Furniture newRole) {
    newRole.x = sourceRole.x;
    newRole.y = sourceRole.y;
    room.roles.removeWhere((item) => (item == sourceRole));
    room.roles.add(newRole);
    room.roles.sort((element1, element2) =>
        ((element1.level ?? 1) - (element2.level ?? 1)));
    state.mDecorationData.refresh();
    state.mAllInSceneFurniture.remove(sourceRole);
    state.mAllInSceneFurniture.add(newRole);
    if (newRole.url?.toLowerCase().endsWith("mp3") == true) {
      AudioPlayerUtil.playUrl(newRole.url!);
    }
  }

  static const defaultDecoration =
      '{"rooms":[{"id":0,"type":0,"sort":0,"roles":[{"id":100000,"name":"草坪","x":0,"y":134,"level":0},{"id":1,"name":"默认墙纸","x":0,"y":0,"level":0},{"id":4,"name":"默认木台","x":0,"y":132,"level":1},{"id":3,"name":"默认邮箱","x":52,"y":65,"level":4}],"width":375,"height":268,"diverHeight":134},{"id":1,"type":0,"sort":1,"roles":[{"id":2,"name":"默认地板","x":0,"y":134,"level":0},{"id":1,"name":"默认墙纸","x":0,"y":0,"level":0}],"width":375,"height":484,"diverHeight":134}]}';

  ///加载装修数据
  loadDecoration(String decoration) async {
    if (!isFurnitureIsLoaded) {
      await Future.delayed(const Duration(milliseconds: 1000));
    }

    ///读取assets中的json文件
    final cacheDecoration = DecorationConfig.fromJson(
        jsonDecode(decoration.isNotEmpty ? decoration : defaultDecoration));
    fillAllFurnitureDetail(cacheDecoration);
    final allRoles = <Furniture>[];
    cacheDecoration?.rooms?.forEach((room) {
      room.roles.removeWhere((e) => e.type == "100");
      allRoles.addAll(room.roles);
      room.roles?.sort((a, b) {
        return (a.level ?? 0) - (b.level ?? 0);
      });
    });

    state.mAllInSceneFurniture.clear();
    state.mAllInSceneFurniture.addAll(allRoles);
    if (cacheDecoration?.rooms?.isNotEmpty ?? false) {
      state.mDecorationData.value = cacheDecoration!.rooms;
      state.mDecorationData.refresh();
      _calculateUsedCount(state.mAllFurniture);
      state.mAllFurniture.refresh();
    }
  }

  ///赋值场景中已使用数量
  _calculateUsedCount(List<Furniture> furniture) {
    if (furniture.isEmpty) {
      return;
    }
    final counts = state.mAllInSceneFurniture.count((v) => v.id);
    for (var item in furniture) {
      item.usedCount = counts[item.id] ?? 0;
      print("计算使用数:${item.name}  ${item.count} ${item.usedCount}");
    }
  }

  ///填充详情数据
  fillAllFurnitureDetail(DecorationConfig config) {
    if (state.mAllFurniture.length <= 1) {
      return;
    }
    const defaultRoom =
        '{"id":1,"type":0,"sort":1,"roles":[{"id":2,"type":"0","cate_id":0,"name":"地板","img":"assets/images/furniture_ground_img.png","x":0,"y":134,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":366,"isEditable":true,"cate":null,"usedCount":0},{"id":1,"type":"1","cate_id":0,"name":"墙","img":"assets/images/furniture_wall_img.png","x":0,"y":0,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":134,"isEditable":true,"cate":null,"usedCount":0}],"width":375,"height":484,"diverHeight":134}';
    final defaultRoles = Room.fromJson(jsonDecode(defaultRoom)).roles;

    for (var room in config.rooms) {
      final filterRole = <Furniture>[];
      for (var role in room.roles) {
        final success = fillFurnitureDetail(role);
        if (!success) {
          if (role.justReplace()) {
            ///替换成默认硬装
            final replaceRole =
                defaultRoles.firstWhereOrNull((r) => (r.id == role.id));
            if (replaceRole != null) {
              filterRole.add(replaceRole);
            }
          }
        } else {
          filterRole.add(role);
        }
      }
      room.roles = filterRole;
    }
  }

  ///填充详细数据
  bool fillFurnitureDetail(Furniture furniture) {
    final data = state.mAllFurniture
        .firstWhereOrNull((item) => (item.id == furniture.id));
    if (data != null) {
      furniture.fillUnChangeAbleData(data);
      return true;
    } else {
      print("填充数据 未找到:${jsonEncode(furniture)}");
    }
    return false;
  }

  deleteRoleClick() {
    final role = state.inEditFurniture.value;
    state.inEditFurniture.value = null;

    state.mAllInSceneFurniture.remove(role);
    lasEditRoom?.roles.remove(role);
    freshMyFurnitureUseCount();
    state.mDecorationData.refresh();
  }

  mirrorRoleClick() {
    final role = state.inEditFurniture.value;
    print("镜像：${role?.mirrorChanged}");
    if (role == null) {
      return;
    }
    state.inEditFurniture.value?.mirrorChanged = !role.mirrorChanged;
    state.inEditFurniture.refresh();
  }

  Room? lasEditRoom;
  var notGivePocketMoney = false;

  GlobalKey<RoomForWeeklyWidgetState>? _findCurrentRoom() {
    for (var rk in state.roomKey.values) {
      final rkBox = rk.currentContext?.findRenderObject() as RenderBox?;

      final room = rk.currentState?.getRoom();
      if (rkBox == null || room == null) {
        continue;
      }
      final position =
          rkBox!.globalToLocal(Offset(100, state.screenHeight.value / 2));
      if (position.dy >= 0 && position.dy <= rkBox.size.height) {
        return rk;
      }
    }
  }

  storeFurnitureClick(Furniture item) {
    exitRoleClick();
    print("添加家具:${item.justReplace()}  ${item.toJson().toString()}");
    if (item.justReplace()) {
      if (item.type == "0") {
        item.y = 134;
      }

      ///替换的不需要具体放到某个房间
      state.inEditFurniture.value = null;
      state.inReplaceFurniture.value = item;
      state.storeExpand.value = false;
      return;
    }
    final roomKey = _findCurrentRoom();
    if (roomKey == null) {
      return;
    }
    final room = roomKey.currentState?.getRoom();
    if (room == null) {
      print("拖拽 空");
      return;
    }
    item.usedCount++;
    final addItem = item.clone();
    addItem.x = 190 - addItem.width / 2;
    addItem.y = 300 - addItem.height / 2;
    addItem.fromStore = true;
    room.roles.add(addItem);
    state.mAllInSceneFurniture.add(addItem);
    final roomBox = roomKey.currentContext?.findRenderObject() as RenderBox?;
    final roomPosition = roomBox?.localToGlobal(Offset(addItem.x, addItem.y));
    state.editGlobalPosition.value =
        Point(roomPosition?.dx ?? 0, roomPosition?.dy ?? 0);
    state.canSave.value = room.canAcceptRole(addItem);
    startEdit(room, addItem);
    state.mAllFurniture.refresh();
    state.mDecorationData.refresh();
  }

  exitRoleClick() {
    final role = state.inEditFurniture.value;
    if (role != null) {
      if (state.canSave.value) {
        if (editPosition != null &&
            !(editPosition!.x == 0 && editPosition!.y == 0)) {
          role.x = editPosition!.x;
          role.y = editPosition!.y;
        }
        state.inEditFurniture.value = null;
        if (lasEditRoom != null &&
            targetRoom != null &&
            lasEditRoom?.id != targetRoom?.id) {
          lasEditRoom!.roles.remove(role);
          targetRoom!.roles.add(role);
        }
        state.mDecorationData.forEach((rm) {
          stableSort(rm.roles, (o1, o2) {
            if (o1.type == "100") {
              o1.level = 100;
            }
            if (o2.type == "100") {
              o2.level = 100;
            }
            return ((o1.level ?? 0) - (o2.level ?? 0));
          });
        });
        state.mDecorationData.refresh();

        final url = role.url ?? "";
        if (url.toLowerCase().endsWith("mp3")) {
          AudioPlayerUtil.playUrl(url);
        }
      } else {
        ///是点击仓库来的，这个时候要还原
        if (role.fromStore) {
          state.mAllInSceneFurniture.remove(role);
          lasEditRoom?.roles.remove(role);
          freshMyFurnitureUseCount();
        }
        state.inEditFurniture.value = null;
      }
    }
    editPosition = null;
    targetRoom = null;
  }

  freshMyFurnitureUseCount() async {
    await _calculateUsedCount(state.mAllFurniture);
    state.mAllFurniture.refresh();
  }

  ///角色点击
  onRoleClick(BuildContext context, Furniture role, Room? room) {
    if (state.inEdit.value) {
      if (role.isEditable != true) {
        return;
      }
      if (role == state.inEditFurniture.value) {
        return;
      }
      exitRoleClick();
      if (role.justReplace()) {
        if (state.storeExpand.value) {
          state.storeExpand.value = false;
        }
        return;
      }

      final renderBox = context.findRenderObject() as RenderBox;
      final position = renderBox.localToGlobal(Offset.zero);
      role.fromStore = false;
      state.editGlobalPosition.value = Point(position.dx, position.dy);
      state.canSave.value = true;

      ///选中置顶
      if (room?.roles?.contains(role) == true) {
        room?.roles?.remove(role);
        room?.roles?.add(role);
      }

      startEdit(room, role);
      state.mDecorationData.refresh();
    }
  }

  void startEdit(Room? room, Furniture editRole) {
    lasEditRoom = room;
    state.inEditFurniture.value = editRole;
    state.inReplaceFurniture.value = null;
    state.storeExpand.value = false;
  }

  //编辑拖动时判断是否需要滚动列表
  void startAutoScroll(double dragY) {
    final screenHeight = Get.height;
    const edgeThreshold = 100.0;
    const scrollSpeed = 20.0;

    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      print("自动滚动");
      final currentOffset = state.scrollController.offset;
      var maxAutoScroll = state.scrollController.position.maxScrollExtent;

      if (currentOffset >= maxAutoScroll) {
        return;
      }
      if (dragY < edgeThreshold) {
        // 下边缘
        state.scrollController.jumpTo(min(
            state.scrollController.position.maxScrollExtent,
            currentOffset + scrollSpeed));
      } else if (dragY > screenHeight - edgeThreshold) {
        // 上边缘
        state.scrollController.jumpTo(max(0, currentOffset - scrollSpeed));
      }
    });
  }

  void stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  onDragStarted(Furniture role) {
    state.canSave.value = true;
    stopAutoScroll();
  }

  PointDouble? editPosition;
  Room? targetRoom;

  onDrag(BuildContext context, DragUpdateDetails details) {
    print("拖拽:");
    final dragBox =
        state.editKey.currentContext?.findRenderObject() as RenderBox?;
    if (dragBox == null) {
      return;
    }
    //编辑家具的起点在屏幕中的坐标
    final dragLTPoint = dragBox.localToGlobal(Offset.zero);
    targetRoom = null;
    for (var rk in state.roomKey.values) {
      final rkBox = rk.currentContext?.findRenderObject() as RenderBox?;

      final room = rk.currentState?.getRoom();
      if (rkBox == null || room == null) {
        continue;
      }
      //编辑家具在房间中的坐标
      final lt = rkBox!.globalToLocal(dragLTPoint);
      if (lt.dy < 0 || lt.dy > rkBox!.size.height) {
        continue;
      }
      targetRoom = room;
      editPosition?.x = lt.dx / 1.w;
      editPosition?.y = lt.dy / 1.w;
      if (room.canAcceptRole(state.inEditFurniture.value!,
          x: editPosition?.x, y: editPosition?.y)) {
        state.canSave.value = true;
      } else {
        state.canSave.value = false;
      }
      print("拖拽:${state.canSave.value}  ${room?.id}");
      break;
    }
    if (targetRoom == null) {
      state.canSave.value = false;
    }
    final y = details.globalPosition.dy;
    startAutoScroll(y);
  }

  onDragEnd(DraggableDetails details) {
    final realOffset = details.offset.translate(14, 14);
    state.editGlobalPosition.value = Point(realOffset.dx, realOffset.dy);
    // state.editPosition.value = realOffset;
    _autoScrollTimer?.cancel();
  }

  String getDecorationString() {
    final List<Map<String, dynamic>> cacheList = [];
    for (var room in state.mDecorationData) {
      final roles = <Map<String, dynamic>>[];

      ///保存是，只保存用户能编辑的数据,以缩小数据大小
      for (var role in room.roles) {
        ///mika都不保存
        if (role.type == "100") {
          continue;
        }
        roles.add({
          "id": role.id,
          "x": role.x,
          "y": role.y,
          "type": role.type,
          "level": role.level,
          "mirror_changed": role.mirrorChanged,
        });
      }
      final roomItem = {
        "id": room.id,
        "type": room.type,
        "width": room.width,
        "height": room.height,
        "sort": room.sort,
        "roles": roles
      };
      cacheList.add(roomItem);
    }
    return json.encode({"rooms": cacheList});
  }
}
