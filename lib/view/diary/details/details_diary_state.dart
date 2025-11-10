import 'dart:async';

// import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/diary_bean.dart';
import '../../../event/home_refresh_event.dart';
import '../../../model/create_diary_mood_bean.dart';

class DetailsDiaryState {
  DetailsDiaryState() {
    ///Initialize variables
  }

  late StreamSubscription<DetalesDiaryEvent> subscription;

  /// 评论控制器、焦点
  final TextEditingController commentController = TextEditingController();
  final FocusNode commentFocusNode = FocusNode();

  /// 刷新控制器-其他过来
  // EasyRefreshController easyRefreshController = EasyRefreshController(
  //   controlFinishRefresh: true,
  //   controlFinishLoad: true,
  // );
  /*RefreshController refreshController =
      RefreshController(initialRefresh: false);*/

  /// 刷新控制器-日历过来
  RefreshController refreshControllerToDiaryGridView =
  RefreshController(initialRefresh: false);

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 屏幕宽度
  var screenWidth = 0.0.obs;

  var imageHeight = 150.0.obs; // 图片初始高度
  var maxStretchHeight = 300.0; // 最大拉伸高度

  /// 对方日记列表
  var otherSideItems = <CreateDiaryMoodBean>[].obs;

  /// 自己日记列表
  var mySideItems = <CreateDiaryMoodBean>[].obs;

  /// 星期文字列表
  var weekStrs = ["周一", "周二", "周三", "周四", "周五", "周六", "周日"];

  /// 星期列表
  final List<Widget> weekItems = [];

  /// 是否有焦点
  var isFocusNode = false.obs;

  /// 日记列表
  var diaryList = <DiaryItemBean>[].obs;

  /// 日记列表相关
  var pageSize = 10;
  var pageNum = 1.obs;

  /// 评论内容
  var commentLength = 0.obs;

  /// 评论的日记下标
  var commentIndex = 0.obs;

  /// 查询日记的日期
  var diaryDate = "".obs;

  /// 编辑日记下标
  var editIndex = 00.obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;
}
