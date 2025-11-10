import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/act_answer_detail_result.dart';
import '../../../bean/tacit_perform_bean.dart';
import '../../../event/home_refresh_event.dart';

class PerformanceViewState {
  PerformanceViewState() {
    ///Initialize variables
  }

  late StreamSubscription<PerformancePageRefreshEvent> refreshSubscription;

  final RefreshController refreshController = RefreshController();

  final ScrollController performanceScrollController = ScrollController();

  /// 你演我猜分页相关
  var performPageSize = 6;
  var performPageNum = 1.obs;
  var tacitPerformBeanList = <ActAnswerDetailResult>[].obs;

}
