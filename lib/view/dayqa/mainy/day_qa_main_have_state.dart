import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

import '../../../bean/day_qa_bean.dart';
import '../../../event/home_refresh_event.dart';

class DayQaMainHaveState {
  DayQaMainHaveState() {
    ///Initialize variables
  }

  late StreamSubscription<DayQaGetRefreshEvent> subscription;

  late StreamSubscription<DayQaGetAllRefreshEvent> subscriptionAll;

  final ScrollController scrollController = ScrollController();

  final EasyRefreshController easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  /// 所有问题状态
  /// 0：代表可以领取新问题（需要判断next_time有没有到达）。1：代表有问题正在回答的过程中
  var status = 0.obs;

  /// 下一次可以领取的时间
  var nextTime = "".obs;

  /// 头部widget显示标识
  /// 0：领取、1：倒计时
  var showTopWidgetType = 3.obs;

  /// 问答列表
  var qaList = <Questions>[].obs;

  /// 当前时间
  var nowDate = "".obs;

  /// 分页相关
  var page = 1.obs;
  var size = 5.obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;

  var showRecommend = false.obs;
}
