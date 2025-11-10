import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

class CommemorateAddEditState {
  CommemorateAddEditState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  final hasInput = false.obs;

  final ShakeAnimationController constellationAnimationController =
      ShakeAnimationController();

  final ShakeAnimationController dateAnimationController =
      ShakeAnimationController();

  //最开始的数据，保存按钮会做对比
  CommemorateItemsData defaultData = CommemorateItemsData(
      id: null, name: '', date: '', style: 0, is_repeat: true, type: 0);

//是否正在保存
  var isSaveing = false;

  var isFocusNode = false.obs;
  final TextEditingController commentController = TextEditingController();
  final FocusNode commentFocusNode = FocusNode();

  // id 如果为空， 那么就是新增
  Rx<CommemorateItemsData> saveData = CommemorateItemsData(
          id: null, name: '', date: '', style: 0, is_repeat: true, type: 0)
      .obs;

  bool get isEdit {
    //是新增
    if (saveData.value.id == null) {
      if (saveData.value.name?.isEmpty ?? true) {
        return false;
      }
      if (saveData.value.date?.isEmpty ?? true) {
        return false;
      }
      return true;
    }

    if (saveData.value.name != defaultData.name) {
      return true;
    }
    if (saveData.value.date != defaultData.date) {
      return true;
    }
    if (saveData.value.is_repeat != defaultData.is_repeat) {
      return true;
    }
    return false;
  }
}
