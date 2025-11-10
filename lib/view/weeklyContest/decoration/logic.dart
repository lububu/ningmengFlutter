import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/dialog/workshop_submit_bottom.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/weeklyContest/decoration/scene/SceneLogic.dart';
import 'package:screenshot/screenshot.dart';

import 'state.dart';

class DecorationLogic extends GetxController {
  final DecorationState state = DecorationState();

  final UserManager userCenter = Get.find<UserManager>();

  final SceneLogic sceneLogic = SceneLogic();
  PageController pageController = PageController();

  final ScreenshotController controller = ScreenshotController();

  //拥有的所有家具
  var mAllInSceneFurniture = globalStoreData.mUserInfoState.mAllInScene;

  StreamSubscription? _subscriptionFurniture;
  StreamSubscription? _subscriptionFurnitureInUse;
  String decoration = "";
  int activityId = 0;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.screenHeight.value = MediaQuery.of(Get.context!).size.height;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    sceneLogic.state.inEdit.value = true;
    decoration = Get.parameters["decoration"] ?? "";
    activityId = int.parse(Get.parameters["activityId"] ?? "0");
    state.name.value = Get.parameters["name"] ?? "";
    state.startTime.value = Get.parameters["startTime"] ?? "0";
    state.endTime.value = Get.parameters["endTime"] ?? "0";
    loadDecoration();
    cateChange(globalStoreData.mUserInfoState.parentCates);

    _subscriptionFurniture = sceneLogic.state.mAllFurniture.listen((_) {
      print("刷新111");
      _fillStoreFurniture();
    });
    _subscriptionFurnitureInUse =
        sceneLogic.state.mAllInSceneFurniture.listen((_) {
      print("刷新222:${sceneLogic.state.mAllInSceneFurniture.length}");
      _fillStoreFurniture();
    });
  }

  @override
  void onClose() {
    _subscriptionFurniture?.cancel();
    _subscriptionFurnitureInUse?.cancel();
    sceneLogic.dispose();
    super.onClose();
  }

  showResult() {
    final decoration = sceneLogic.getDecorationString();

    controller
        .capture(delay: const Duration(milliseconds: 100))
        .then((image) async {
      if (image != null) {
        showWorkshopSubmitBottom(
                image, decoration, activityId, decoration != firstDecoration, state.name.value, state.startTime.value, state.endTime.value)
            .then((value) {
          if (value == true) {
            Get.back(result: true);
          }
        });
      }
    });
  }

  String firstDecoration = "";

  ///加载装修数据
  loadDecoration() async {
    await sceneLogic.copyAllFurniture();
    await sceneLogic.loadDecoration(decoration);
    firstDecoration = sceneLogic.getDecorationString();
  }

  cateChange(List<ParentCates> parentCates) {
    state.parentCatList.clear();
    state.parentCatList.addAll(parentCates);
    if (state.selectParentCatID.value == 0 && parentCates.isNotEmpty) {
      parentCateSelect(parentCates.first);
    }
  }

  exitEdit(BuildContext context) {
    showPublicDeteleDialog(context, "确定不保存装修吗？", "直接退出", "我再想想", () {
      sceneLogic.state.inEditFurniture.value = null;
      sceneLogic.state.inReplaceFurniture.value = null;
      Get.back();
    }, () {});
  }

  saveEdit() async {
    sceneLogic.exitRoleClick();
    sceneLogic.state.inEditFurniture.value = null;
    sceneLogic.state.inReplaceFurniture.value = null;

    showResult();
  }

  //父分类选择
  parentCateSelect(ParentCates parentCate) {
    if (state.selectParentCatID.value == parentCate.id) {
      sceneLogic.state.storeExpand.value = true;
      return;
    }
    state.selectParentCatID.value = parentCate.id;
    state.catList.value = parentCate.cates;
    childCateSelect(0, force: true);
  }

  //子分类选择
  childCateSelect(int id, {bool force = false}) {
    if (state.selectCatID.value == id && !force) {
      sceneLogic.state.storeExpand.value = true;
      return;
    }
    state.selectCatID.value = id;
    sceneLogic.state.storeExpand.value = true;

    _fillStoreFurniture();
  }

  ///当前分类下的所有家具
  final mCurrentFurniture = <Furniture>[];

  _fillStoreFurniture() {
    final allFurniture = sceneLogic.state.mAllFurniture;
    if (allFurniture.isEmpty || state.selectParentCatID.value == 0) {
      mCurrentFurniture.clear();
      return;
    }
    final secondsCate = <int>[];
    if (state.selectCatID.value == 0) {
      secondsCate.addAll(state.catList.value.map((cat) => cat.id!));
    } else {
      secondsCate.add(state.selectCatID.value);
    }
    mCurrentFurniture.clear();
    mCurrentFurniture.addAll(allFurniture.where((item) {
      return secondsCate.contains(item.cateId);
    }));
    _freshCurrentStore();
  }

  int pageCount = 8;

  ///刷新当前仓库的家具的状态
  _freshCurrentStore() {
    final hardFurniture =
        globalStoreData.mUserInfoState.mAllInScene.where((item) {
      print("刷新家具======${item.justReplace()}  ${item.name}");
      return item.justReplace();
    }).toList();
    final group = hardFurniture.group((item) => item.type);
    state.furniture.clear();
    state.furniture.addAll(mCurrentFurniture.where((item) {
      ///只是替换的家具，要求都要显示在仓库
      if (item.justReplace()) {
        final typeInRoom = group[item.type] = group[item.type] ?? [];
        final needShow =
            typeInRoom.firstWhereOrNull((it) => item.id != it.id) != null;
        return needShow;
      }
      return (item.count > item.usedCount);
    }));

    ///计算state.furniture的页数，每页8个，不整除，也算一整页
    state.totalPage.value = (state.furniture.length / pageCount).ceil();
    print("刷新仓库家具:${state.furniture.length}");
    state.furniture.refresh();
  }

  storeFurnitureClick(Furniture item) {
    sceneLogic.storeFurnitureClick(item);
  }
}
