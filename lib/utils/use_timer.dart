import 'dart:async';
import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mika/core/audio/audio_player_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';

import '../core/utils/my_sp_util.dart';

// 统计使用时长
class UseTimeAnalysis {
  init() async {
    print("UseTimeAnalysis init");
    final day = MySPUtil.get<String>("use_time_date");
    final today = DateFormat("yyyyMMdd").format(DateTime.now());
    if (today != day) {
      MySPUtil.set("use_time_date", today);
      MySPUtil.set("use_time_seconds", 0);
      globalStoreData.todayUseSeconds = 0;
    } else {
      globalStoreData.todayUseSeconds =
          MySPUtil.get<int>("use_time_seconds") ?? 0;
    }

    startTimer();
  }

  Timer? timer;

  ///统计使用时长
  startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (v) {
      globalStoreData.todayUseSeconds++;
      if (globalStoreData.todayUseSeconds % 10 == 0) {
        _saveTime();
      }
    });
  }

  _saveTime() {
    print("保存今日时长:${globalStoreData.todayUseSeconds}s");
    MySPUtil.set("use_time_seconds", globalStoreData.todayUseSeconds);
  }

  stopTimer() {
    _saveTime();
    timer?.cancel();
    timer = null;
  }
}
