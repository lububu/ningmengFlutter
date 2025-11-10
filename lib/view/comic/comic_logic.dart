import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../bean/mika_tales_bean.dart';
import '../../core/utils/my_sp_util.dart';
import '../../net/api.dart';
import '../../user/user_center.dart';
import 'comic_state.dart';

class ComicLogic extends GetxController {
  final ComicState state = ComicState();
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.isIdCar.value = Get.parameters['isIdCar'] ?? "";

    if (Get.arguments is MikaTalesItems) {
      final item = Get.arguments as MikaTalesItems;
      print("四格漫画数据${jsonEncode(item)}");
      state.awards.value = Get.arguments;
      state.taleId.value = item.id ?? -1;
    }
    _startImageAnimation();
  }

  var clickCount = 0;

  realJump() {
    if (state.taleId.value > -1) {
      doHttpFinishTale();
    }
    Get.back();
  }

  onGroupClick() {
    if (clickCount > 3) {
      realJump();
      return;
    }
    state.opacityList[clickCount] = 1.0;
    clickCount++;
    doAnimation();
  }

  Timer? delay;

  doAnimation({int duration = 2000}) {
    if (clickCount > 3) {
      return;
    }
    delay?.cancel();
    delay = Timer(Duration(milliseconds: duration), () {
      delay?.cancel();
      state.opacityList[clickCount] = 1.0;
      if (clickCount < 3) {
        clickCount++;
        doAnimation();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    Get.delete<ComicLogic>(tag: MySPUtil.get("comicKey"));
    MySPUtil.set("comicKey", "");
  }

  @override
  void dispose() {
    delay?.cancel();
    super.dispose();
  }

  /// 启动动画
  void _startImageAnimation() {
    doAnimation(duration: 0);
  }

  /// 跳过
  void skip() {
    if (clickCount >= 3) {
      realJump();
      return;
    }
    delay?.cancel();
    // 取消所有未执行的延迟动画
    // 立即显示所有图片
    state.opacityList.value = [1.0, 1.0, 1.0, 1.0];
    clickCount = 3;
  }

  /// 返回
  void back() {
    realJump();
  }

  /// 完成Mika故事
  doHttpFinishTale() {
    print("完成故事");
    Api.post((client) {
      return client.finishTale(state.taleId.value);
    }).then((result) async {
      userCenter.calculateUnRedStoryAndFootstepNum("tales");
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
