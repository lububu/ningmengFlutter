import 'dart:collection';
import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:mika/core/cache/cache_manager.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';

import '../../message/message_manager.dart';
import '../../net/api.dart';

///@desc 场景中的装修数据处理
///@user zchso
///@date 2025/7/7 18:12
class SceneHelper {
  var mikaNum = "";
  var mRoomCount = 1;
  var state = globalStoreData.mUserInfoState;

  setMikaNum(String num, int myRoomCount) {
    print("刷新家具:setMikaNum ${num}");
    if (num.isEmpty) {
      mikaNum = num;
      return;
    }
    if (mikaNum == num) {
      return;
    }
    mikaNum = num;
    mRoomCount = myRoomCount;

    initMyFurniture().then((_) {
      loadMyDecoration();
    });
  }

  ///刷新我的所有家具
  Future<void> freshMyFurniture() async {
    if (mikaNum.isEmpty) {
      return;
    }
    final key = "my_furniture_last_time_${mikaNum}";
    final updateCacheTime = MySPUtil.get<int>(key) ?? 0;
    print("获取家具列表:${key} ${updateCacheTime}");
    final result = await Api.post((client) {
      return client.listUserFurnitureByUpdateTime(updateCacheTime, 100);
    }).catchError((e) {
      print(e.toString());
      print("获取家具列表出错:${e.toString()}");
    });

    print("获取家具列表结果:${jsonEncode(result?.furniture)}");
    if (result == null || result.furniture.isNotEmpty != true) {
      return;
    }
    final cate2parentCate = <int, int>{};
    result!.parentCates.forEach((pc) {
      pc.cates.forEach((ca) {
        cate2parentCate[ca.id!] = pc.id;
      });
    });

    ///这儿赋值父级分类id
    result!.furniture.forEach((element) {
      element.parentType = cate2parentCate[element.cateId] ?? 1;
    });
    final mAllFurnitureIds = HashSet<int>();
    result!.furniture.forEach((element) => mAllFurnitureIds.add(element!.id));

    ///移除以前的家具
    state.mAllFurniture
        .removeWhere((element) => mAllFurnitureIds.contains(element.id));
    state.mAllFurniture.addAll(result!.furniture);
    final isFinish = result.furniture.length < 100;
    final lastTime = result.furniture.last.update_timestamp;
    final keyCache = "my_furniture_${mikaNum}";
    saveCacheData(
        keyCache, jsonEncode(state.mAllFurniture), const Duration(days: 30));
    if (result!.parentCates.isNotEmpty == true) {
      final keyCate = "my_furniture_cate_${mikaNum}";
      saveCacheData(
          keyCate, jsonEncode(result!.parentCates), const Duration(days: 30));
      state.parentCates.clear();
      state.parentCates.addAll(result!.parentCates);
    }

    ///记录增量跟新时间点，一般是一次请求的最后一条的更新时间
    if (lastTime != null) {
      MySPUtil.set(key, lastTime);
      if (!isFinish) {
        await freshMyFurniture();
      }
    }
  }

  ///初始化我的家具
  Future<void> initMyFurniture() async {
    print("加载我的家具:${mikaNum}");
    if (mikaNum.isEmpty) {
      return;
    }

    ///我的家具
    final key = "my_furniture_${mikaNum}";
    final data =
        await getCacheData<List<Furniture>>(key, ignoreTime: true, (obj) {
      return (obj as List).map((item) {
        return Furniture.fromJson(item as Map<String, dynamic>);
      }).toList();
    });
    state.mAllFurniture.clear();
    if (data != null) {
      state.mAllFurniture.addAll(data);
    } else {
      final lastTimeKey = "my_furniture_last_time_${mikaNum}";
      MySPUtil.set(lastTimeKey, 0);
    }

    ///添加一个草坪
    state.mAllFurniture.add(Furniture(
        id: 100000,
        type: "2",
        cateId: 0,
        name: "草坪",
        img: "assets/images/room_grass.png",
        level: 0,
        width: 375,
        height: 134,
        moveAble: false,
        isEditable: false));

    ///分类数据
    final keyCate = "my_furniture_cate_${mikaNum}";
    final cateData =
        await getCacheData<List<ParentCates>>(keyCate, ignoreTime: true, (obj) {
      return (obj as List)
          .map((item) => ParentCates.fromJson(item as Map<String, dynamic>))
          .toList();
    });
    if (cateData != null) {
      state.parentCates.clear();
      state.parentCates.addAll(cateData);
    }

    await freshMyFurniture();
  }

  ///加载我的装修数据
  Future<void> loadMyDecoration({bool forceReload = true}) async {
    if (mikaNum.isEmpty) {
      return;
    }
    print("加载我的装修${forceReload}");
    final cacheKey = "3my_decoration_${mikaNum}";
    DecorationConfig? decoration;
    try {
      decoration = await getCacheData<DecorationConfig>(cacheKey,
          ignoreTime: true, (obj) {
        print(json.encode(obj));
        return DecorationConfig.fromJson(obj as Map<String, dynamic>);
      });
    } catch (e) {
      print(e);
    }
    print("加载我的装修 111 ${decoration}");
    if (decoration == null || forceReload) {
      ///加载网络或者添加默认装扮
      var result = await Api.post((client) {
        return client.requestMyDecoration();
      }).catchError((e) {
        null;
      });

      ///读取assets中的test_decoration.json文件
      var decorations = result?.decorations ?? "";
      DecorationConfig? config;
      try {
        config = DecorationConfig.fromJson(jsonDecode(decorations));
      } catch (e) {
        print(e);
      }

      print("加载我的装修 222 ${config}");
      if (config != null) {
        saveCacheData(cacheKey, json.encode(config), const Duration(days: 7));
        decoration = config;
      }
    }
    const defaultDecoration =
        '{"rooms":[{"id":0,"type":0,"sort":0,"roles":[{"id":100000,"name":"草坪","x":0,"y":134,"level":0},{"id":1,"name":"默认墙纸","x":0,"y":0,"level":0},{"id":4,"name":"默认木台","x":0,"y":132,"level":1},{"id":3,"name":"默认邮箱","x":52,"y":65,"level":4}],"width":375,"height":268,"diverHeight":134},{"id":1,"type":0,"sort":1,"roles":[{"id":2,"name":"默认地板","x":0,"y":134,"level":0},{"id":1,"name":"默认墙纸","x":0,"y":0,"level":0}],"width":375,"height":484,"diverHeight":134}]}';
    print("加载我的装修 333 ${decoration}");

    ///读取assets中的json文件
    decoration ??= DecorationConfig.fromJson(jsonDecode(defaultDecoration));
    //重新设置下房间id，防止房间id重复导致的渲染问题
    int index = 1;
    for (var room in decoration.rooms) {
      room.id = index;
      room.sort = index;
      index++;
    }
    fillAllFurnitureDetail(decoration);
    state.mAllInScene.clear();

    decoration?.rooms?.forEach((room) {
      state.mAllInScene.addAll(room.roles);
      room.roles?.sort((a, b) {
        return (a.level ?? 0) - (b.level ?? 0);
      });
    });

    if (decoration?.rooms?.isNotEmpty ?? false) {
      state.mDecorationData.value = decoration!.rooms;
      state.mDecorationData.refresh();
      _calculateUsedCount(state.mAllFurniture);
    }
    _checkDecoration();
    _addMikaRole();
    if (!state.loadSuccess.value) {
      Future.delayed(const Duration(milliseconds: 300), () {
        state.loadSuccess.value = true;
      });
    }
  }

  setNewRooms(List<Room> rooms) {
    state.mAllInScene.clear();
    rooms?.forEach((room) {
      state.mAllInScene.addAll(room.roles);
      room.roles?.sort((a, b) {
        return (a.level ?? 0) - (b.level ?? 0);
      });
    });
    if (rooms?.isNotEmpty ?? false) {
      state.mDecorationData.value = rooms;
      state.mDecorationData.refresh();
      _calculateUsedCount(state.mAllFurniture);
    }
    _checkDecoration();
    _addMikaRole();
    saveDecoration();
  }

  ///填充详情数据
  fillAllFurnitureDetail(DecorationConfig config) {
    print("填充数据 我的家具数量：${state.mAllFurniture.length}");

    if (state.mAllFurniture.length <= 1) {
      return;
    }
    const defaultRoom =
        '{"id":1,"type":0,"sort":1,"roles":[{"id":2,"type":"0","cate_id":0,"name":"地板","img":"assets/images/furniture_ground_img.png","x":0,"y":134,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":366,"isEditable":true,"cate":null,"usedCount":0},{"id":1,"type":"1","cate_id":0,"name":"墙","img":"assets/images/furniture_wall_img.png","x":0,"y":0,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":134,"isEditable":true,"cate":null,"usedCount":0}],"width":375,"height":484,"diverHeight":134}';
    final defaultRoles = Room.fromJson(jsonDecode(defaultRoom)).roles;

    for (var room in config.rooms) {
      final filterRole = <Furniture>[];
      for (var role in room.roles) {
        fillFurnitureDetail(role);
        final success = fillFurnitureDetail(role);
        print("填充数据 ${role.name}：${success}");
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
      return false;
    }
  }

  _addMikaRole() {
    if (state.mDecorationData.isEmpty) {
      return;
    }
    final lastKey = "last_reset_mika_time_${mikaNum}";

    final lastMikaRoomKey = "last_reset_mika_room_${mikaNum}";

    ///上次mika的房间
    int lastMikaRoom = MySPUtil.get<int>(lastMikaRoomKey) ?? 1;

    ///随机重置mika位置
    final needRestMika = (mRoomCount > 1) &&
        (DateTime.now().millisecondsSinceEpoch -
                (MySPUtil.get<int>(lastKey) ?? 0)) >
            const Duration(hours: 4).inMilliseconds;
    if (needRestMika) {
      lastMikaRoom = Random().nextInt((state.mDecorationData.length - 1)) + 1;
    }
    for (var index = 0; index < state.mDecorationData.value.length; index++) {
      final room = state.mDecorationData.elementAt(index);
      if (room.roles.isNotEmpty) {
        final mikaRole = room.roles
            .firstWhereOrNull((furniture) => (furniture.type == "100"));
        if (index != lastMikaRoom && mikaRole != null) {
          room.roles.remove(mikaRole);
        }
        if (index == lastMikaRoom && mikaRole == null) {
          final mika = Furniture(
              id: -100,
              name: "mika",
              img: "",
              x: 140.0,
              y: 320,
              anchorX: 0.5,
              anchorY: 1,
              level: 100,
              limitRange: "",
              moveAble: false,
              fish: 0,
              width: 100,
              height: 100,
              type: "100",
              mirrorChangAble: false);
          room.roles.add(mika);
        }
      }
    }
    if (needRestMika) {
      MySPUtil.set(lastKey, DateTime.now().millisecondsSinceEpoch);
    }
    state.mDecorationData.refresh();
  }

  ///检查装修
  void _checkDecoration() {
    addRoom(mRoomCount);
  }

  saveDecoration({bool needPost = true}) async {
    final cacheKey = "3my_decoration_${mikaNum}";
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
          "isClicked": role.isClicked,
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
    try {
      final decoration = json.encode({"rooms": cacheList});
      saveCacheData(cacheKey, decoration, const Duration(days: 7));
      if (!needPost) {
        return;
      }
      Api.post((client) {
        return client.saveMyDecoration(decoration);
      }).then((v) {
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_DECORATION);
      }).catchError((e) {});
    } catch (e) {
      print(e);
    }
  }

  freshMyFurnitureUseCount() async {
    await _calculateUsedCount(state.mAllFurniture);
    state.mAllFurniture.refresh();
  }

  ///赋值场景中已使用数量
  _calculateUsedCount(List<Furniture> furniture) {
    if (furniture.isEmpty) {
      return;
    }
    final counts = state.mAllInScene.count((v) => v.id);
    for (var item in furniture) {
      item.usedCount = counts[item.id] ?? 0;
      print("计算使用数:${item.name}  ${item.count} ${item.usedCount}");
    }
  }

  Future<void> addRoom(int owenCount) async {
    final realRoom = state.mDecorationData.length - 1;
    print("添加房间:${realRoom}  ${owenCount}");
    if (realRoom >= owenCount) {
      return;
    }
    final decoration = <Room>[];
    decoration.addAll(state.mDecorationData);
    for (var i = realRoom; i < owenCount; i++) {
      const defaultRoom =
          '{"id":1,"type":0,"sort":1,"roles":[{"id":2,"type":"0","cate_id":0,"name":"地板","img":"assets/images/furniture_ground_img.png","x":0,"y":134,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":366,"isEditable":true,"cate":null,"usedCount":0},{"id":1,"type":"1","cate_id":0,"name":"墙","img":"assets/images/furniture_wall_img.png","x":0,"y":0,"anchor_x":0,"anchor_y":0,"level":0,"limit_range":"0.0,1.0,0.0,1.0","move_able":false,"fish":100,"count":1,"width":375,"height":134,"isEditable":true,"cate":null,"usedCount":0}],"width":375,"height":484,"diverHeight":134}';
      final room = Room.fromJson(jsonDecode(defaultRoom));
      decoration.add(room);
    }
    for (int i = 0; i < decoration.length; i++) {
      decoration[i].id = (i + 1);
      decoration[i].sort = (i + 1);
    }
    state.mDecorationData.value = decoration;
    saveDecoration();
  }
}
