import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/tacit_questions_bean.dart';
import '../../../event/home_refresh_event.dart';

class QuestionState {
  QuestionState() {
    ///Initialize variables
  }

  late StreamSubscription<QuestionPageRefreshEvent> refreshSubscription;

  final RefreshController refreshController = RefreshController();

  final ScrollController questionScrollController = ScrollController();

  /// 你问我猜分页相关
  var questionPageSize = 6;
  var questionPageNum = 1.obs;
  var questionBeanList = <TacitQuestionsItem>[].obs;
}
