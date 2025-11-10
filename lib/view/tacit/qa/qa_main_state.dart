import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/tacit_questions_bean.dart';
import '../../../event/home_refresh_event.dart';

class QaMainState {
  QaMainState() {
    ///Initialize variables
  }

  // late StreamSubscription<QaMainRefreshEvent> subscription;

  final EasyRefreshController easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  final ScrollController listController = ScrollController();

  // 发送消息用
  var targetCode = "".obs;

  // 问答列表
  var tacitQuestionsList = <TacitQuestionsItem>[].obs;

  /// 分页相关
  var page = 1.obs;
  var size = 5.obs;
}
