import 'dart:async';

import 'package:get/get.dart';

import '../../../event/home_refresh_event.dart';

class DayQaMainNotState {
  DayQaMainNotState() {
    ///Initialize variables
  }

  // 任务ID，如果不为空就表示是做任务进来
  var taskId = "".obs;

  late StreamSubscription<DayQaGetRefreshFirstEvent> subscription;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;
}
