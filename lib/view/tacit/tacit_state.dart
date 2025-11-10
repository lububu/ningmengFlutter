import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../bean/tacit_main_bean.dart';
import '../../bean/tacit_perform_bean.dart';
import '../../bean/tacit_picture_bean.dart';
import '../../bean/tacit_questions_bean.dart';
import '../../event/home_refresh_event.dart';
import '../../event/message_event.dart';

class TacitState {
  TacitState() {
    ///Initialize variables
  }

  late StreamSubscription<RefreshTacitEvent> refreshTacitSubscription;

  late StreamSubscription<FreshEvent> subscription;

  late PageController pageController;

  final ScrollController scrollController = ScrollController();

  /// 是否首次进入
  var isFirst = true.obs;

  /// ViewPager页数
  var pageCount = 0.obs;

  /// 默契首页数据
  var tacitMainBean = Rx<TacitMainBean?>(null);

  /// 你演我猜消息ID（用于获取未读数量）
  var newPerformId = 0.obs;

  /// 你说我猜消息ID（用于获取未读数量）
  var newAudioGroupId = ''.obs;

  /// 闺蜜答题正确率
  var otherRightRate = 0.obs;
  /// 闺蜜答题总数
  var otherTotal = 0.obs;

  /// 自己答题正确率
  var myRightRate = 0.obs;
  /// 自己答题总数
  var myTotal = 0.obs;

  ///  默契值
  var tacitValue = 0.obs;

  /// 你演我猜今日状态,1：去答题 2：去表演 3：去出题
  var performDayStatus = 0.obs;

  /// 你画我猜今日状态，1：去答题 2：催一催 3：去出题
  var pictureDayStatus = 0.obs;

  /// 你说我猜今日状态，1：去答题 2：去表演 3：去出题
  var speakDayStatus = 0.obs;

  /// 你问我猜今日状态，1：去答题 2：催一催 3：去出题
  var questionDayStatus = 0.obs;

  /// 来源下标，用于进入后显示第几页viewpager
  var sourceIndex = 0.obs;
}
