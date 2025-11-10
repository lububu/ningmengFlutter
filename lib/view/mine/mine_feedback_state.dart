import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/mine/data/mine_feedback_data.dart';

class MineFeedBackState {
  MineFeedBackState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  //输入框的值
  var inputString = ''.obs;
  //输入框控制器
  final TextEditingController textFiledController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  var feedbackList = RxList<MineFeedBackItemsData>();

  final EasyRefreshController easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  /// 分页相关
  var page = 1.obs;
  var size = 5.obs;
}
