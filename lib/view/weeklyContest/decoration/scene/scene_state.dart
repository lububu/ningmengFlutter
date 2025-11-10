import 'dart:collection';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/main/scene.dart';
import 'package:mika/view/weeklyContest/decoration/scene/scene_for_weekly.dart';

class SceneState {

  RxList<ParentCates> parentCates = RxList<ParentCates>();

  final GlobalKey listKey = GlobalKey();
  final GlobalKey editKey = GlobalKey();

  var statusBarHeight = 0.0.obs;
  var screenHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  final ScrollController scrollController = ScrollController();

  ///当前场景中使用的所有家具
  var mAllInSceneFurniture = RxList<Furniture>();
  ///编辑是否改变过
  final HashMap<String, GlobalKey<RoomForWeeklyWidgetState>> roomKey =
      HashMap<String, GlobalKey<RoomForWeeklyWidgetState>>();

  //是否在编辑模式
  var inEdit = true.obs;

  var storeExpand = false.obs;

  var showUnlockRoomAnimation = false.obs;

  ///是否展示锁房间
  var showLockRoom = false.obs;

  ///我的装修
  var mDecorationData = RxList<Room>();

  ///我的所有家具
  var mAllFurniture = RxList<Furniture>();


  //正在拖动中的家具
  Rx<Furniture?> inEditFurniture = Rx<Furniture?>(null);
  Rx<Furniture?> inReplaceFurniture = Rx<Furniture?>(null);

  var editGlobalPosition = Rx<Point?>(null);
  var canSave = true.obs;


  getRoomKey(String roomId) {
    print("获取房间GlobalKey：${roomId}");
    if (roomKey.containsKey(roomId)) {
      return roomKey[roomId]!;
    }
    roomKey[roomId] = GlobalKey();
    return roomKey[roomId]!;
  }
}
