import 'package:flutter/animation.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';

import '../../../bean/meme_question_bean.dart';

class MemeTheaterState {
  MemeTheaterState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 游戏信息
  var gameBean = Rx<MemeQuestionBean?>(null);

  /// 当前选择答案下标
  var selectIndex = 99.obs;

  /// 声音播放动画控制器
  var audioPlayControllers = <AnimationController>[].obs;

  /*/// 声音播放动画控制器-第一个
  late AnimationController audioPlayOneController;

  /// 声音播放动画控制器-第二个
  late AnimationController audioPlayTwoController;

  /// 声音播放动画控制器-第三个
  late AnimationController audioPlayThreeController;*/
}
