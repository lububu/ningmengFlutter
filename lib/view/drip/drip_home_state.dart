import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/event/home_refresh_event.dart';
import 'package:mika/model/create_diary_mood_bean.dart';
import 'package:mika/view/drip/widget/emoji_animation_data.dart';

import '../../bean/album_list_bean.dart';

class DripHomeState {
  DripHomeState() {
    ///Initialize variables
  }

  // late StreamSubscription<HomeRefreshEvent> subscription;
  var shouldStartAnimations = false.obs;

  // 添加7个表情的动画状态
  var emojiAnimations = [
    EmojiAnimationData(),
    EmojiAnimationData(),
    EmojiAnimationData(),
    EmojiAnimationData(),
    EmojiAnimationData(),
    EmojiAnimationData(),
    EmojiAnimationData(),
  ].obs;

  /// 按钮旋转角度
  var buttonRotationAngle = 0.0.obs;

  /// 延迟点击的判断
  var isClick = false;

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 底部原生导航高度（如系统底部黑条）
  var bottomNaviHeight = 0.0.obs;

  /// 屏幕宽度
  var screenWidth = 0.0.obs;

  /// 对方日记列表
  var otherSideItems = <CreateDiaryMoodBean>[].obs;

  /// 自己日记列表
  var mySideItems = <CreateDiaryMoodBean>[].obs;

  /// 星期文字列表
  var weekStrs = ["周一", "周二", "周三", "周四", "周五", "周六", "周日"];

  /// 星期列表
  final List<Widget> weekItems = [];

  /// 今天日期
  var toDay = ''.obs;
  var toYearMonth = ''.obs;

  /// 当天写日记类型：0都没有写、1仅对方写、2仅自己写、3双方都写
  var writeDiaryType = 4.obs;
  /// 日记标语
  var writeDiaryStr = "".obs;

  late StreamSubscription<RefreshDiaryEvent> refreshDiarySubscription;

  void reset() {
    for (var emoji in emojiAnimations) {
      emoji.opacity.value = 0.0;
      emoji.scale.value = 0.0;
    }
    buttonRotationAngle.value = 0.0;
    writeDiaryType.value = 4;
    writeDiaryStr.value = "";

    toDay = ''.obs;
    toYearMonth = ''.obs;
  }
}
