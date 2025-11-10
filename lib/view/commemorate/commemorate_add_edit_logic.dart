import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/app.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/event/home_refresh_event.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/task_utils.dart';
import 'package:mika/view/commemorate/commemorate_a_base_logic.dart';
import 'package:mika/view/commemorate/commemorate_add_edit_state.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';

class CommemorateAddEditLogic extends CommemorateBaseGetxContrller {
  final CommemorateAddEditState state = CommemorateAddEditState();

  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;

    // 获取传递的参数
    var saveModel = jsonDecode(Get.parameters['model']!);
    state.saveData.value = CommemorateItemsData.fromJson(saveModel);

    state.defaultData = CommemorateItemsData.fromJson(saveModel);
  }

  @override
  void onReady() {
    super.onReady();
  }

  //点击名称完成
  void sendComment() {
    if (state.commentController.text.isEmpty) {
      MyToastUtil.showFormalToast("请输入名称哦~");
      return;
    }

    final textStr = state.commentController.text.characters.take(8);
    final text = textStr.toString();

    state.isFocusNode.value = false;
    state.commentFocusNode.unfocus();
    state.saveData.value.name = text;
    state.saveData.refresh();
  }

  /// 获取焦点
  void commentFocusNode() {
    state.isFocusNode.value = true;
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(Get.context!).requestFocus(state.commentFocusNode);
    });
    update();
  }

  ///保存纪念日
  Future<void> saveCommemorate() async {
    if (state.isSaveing == true) {
      return;
    }
    state.isSaveing = true;
    int? id = state.saveData.value.id;
    String name = state.saveData.value.name ?? '';
    String date = (state.saveData.value.date) ?? '';
    bool isRepeat = state.saveData.value.is_repeat ?? false;
    int style = state.saveData.value.style ?? 0;
    if (date.isEmpty) {
      date = Jiffy.now().format(pattern: 'yyyy-MM-dd');
    } else {
      date = Jiffy.parse(date).format(pattern: 'yyyy-MM-dd');
    }

    if (name.isEmpty) {
      MyToastUtil.showFormalToast('请输入纪念日名称');
      return;
    }

    await Api.post((client) {
      return client.saveAnniversary(id, name, date, isRepeat, style);
    }).then((v) {
      MyToastUtil.showFormalToast((id == null) ? "纪念日设置成功~" : "修改成功辣~");
      if (id == null) {
        // 新增，埋点
        ssReportSSEEvent('date_new_suc', parameters: {
          'date_number': (state.saveData.value.allNumCount ?? 0) + 1
        });
      }

      App.eventBus.fire(CommemorateRefreshEvent());
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      state.isSaveing = false;
      MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_FRESH_COMMEMORATE);
      onBackClick();
      finishTask("anniversary");
    }).catchError((e) {
      state.isSaveing = false;
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      // onBackClick();
    });
  }

  ///修改领证日期
  void updateCer() {
    if (state.isSaveing == true) {
      return;
    }
    state.isSaveing = true;
    var user = userCenter.user;
    if (user == null) {
      return;
    }
    if (user.name == null) {
      return;
    }
    String date = state.saveData.value.date ?? '';
    if (date == '') {
      date = Jiffy.now().format(pattern: 'yyyy-MM-dd HH:mm:ss');
    } else {
      date = Jiffy.parse(date).format(pattern: 'yyyy-MM-dd HH:mm:ss');
    }
    print(user.constellation);

    Api.post((client) {
      return client.modifyMikaInfo(
        user.name!,
        user.gender ?? '女',
        user.head ?? '',
        user.birthday ?? '',
        user.constellation ?? '',
        date,
      );
    }).then((v) {
      MyToastUtil.showFormalToast("修改成功辣");
      userCenter.updateUserinfo();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      Future.delayed(const Duration(seconds: 1)).then((v) {
        App.eventBus.fire(HomeRefreshEvent());
        App.eventBus.fire(CommemorateRefreshEvent());
        state.isSaveing = false;
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_COMMEMORATE);
        Get.back();
      });
    }).catchError((e) {
      state.isSaveing = false;
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  @override
  void onClose() {
    state.constellationAnimationController.removeListener();
    state.dateAnimationController.removeListener();
    super.onClose();
  }
}
