import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/question_item_bean.dart';
import '../../../event/home_refresh_event.dart';

class DayQaAnswerState {
  DayQaAnswerState() {
    ///Initialize variables
  }

  late StreamSubscription<DayQaRefreshAnswerEvent> subscription;

  final TextEditingController inputController = TextEditingController();
  final FocusNode inputFocusNode = FocusNode();

  final ScrollController scrollController = ScrollController();

  final EasyRefreshController easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  /// 问题ID
  var questionId = "".obs;

  /// day 字符串
  var dayStr = "".obs;

  /// 回答实体类
  var answerBean = Rx<QuestionItemBean?>(null);

  /// 回答列表
  var answers = <Answer>[].obs;

  /// 分页相关
  var page = 1.obs;
  var size = 5.obs;

  /// 自己有没有回答
  var isMyAnswer = false.obs;

  /// 对方有没有回答
  var isOtherAnswer = false.obs;

  /// 如果有值说明是从DayQaMainNotPage进入
  var isFromDayQaMainNotPage = "".obs;

  /// 回答输入是否为空
  var isInputNull = true.obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;
}
