import 'dart:async';

import 'package:flutter/animation.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';
import '../../../widgets/audio_record.dart';

class AlreadyWeekWishState {
  AlreadyWeekWishState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满周数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  ///是否显示录音
  var showAudioRecord = false.obs;
  /// 音频路径
  var currentAudioPath = "".obs;
  /// 录音器
  late FlutterSoundRecorder audioRecorder;
  /// 录音订阅
  late StreamSubscription<RecordingDisposition>? recordingSubscription;
  /// 录音控制器
  AudioRecordLogic audioRecordLogic = AudioRecordLogic();

  /// 跳过动画控制器
  late AnimationController skipAnimationController;
  /// 跳过动画控制器（值）
  late Animation<double> skipAnimation;
  /// 跳过透明度
  var skipOpacity = 0.0.obs;
  /// 是否点击了跳过
  var isSkip = false.obs;

  /// 页面动画控制器
  late AnimationController pageAnimationController;
  /// 页面动画控制器（值）
  late Animation<double> pageAnimation;
  /// 页面透明度
  var pageOpacity = 0.0.obs;

  /// 吹蜡烛控制器
  late AnimationController extinguishAnimationController;

  /// mika许愿完控制器
  late AnimationController blowAnimationController;

  /// 撒花动画控制器
  late AnimationController sprinkleFlowersAnimationController;

  /// 是否完成许愿
  var isWishComplete = false.obs;

  /// 是否吹完蜡烛
  var isBlowComplete = false.obs;

  /// 是否开始撒花
  var isStartBlow = false.obs;
}
