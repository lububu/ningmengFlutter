import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/tacit_audio_bean.dart';
import '../../../event/home_refresh_event.dart';

class SpeakState {
  SpeakState() {
    ///Initialize variables
  }

  late StreamSubscription<SpeakPageRefreshEvent> refreshSubscription;

  final RefreshController refreshController = RefreshController();

  final ScrollController speakScrollController = ScrollController();

  /// 你说我猜分页相关
  var speakPageSize = 6;
  var speakPageNum = 1.obs;
  var speakBeanList = <TacitAudioItem>[].obs;
}
