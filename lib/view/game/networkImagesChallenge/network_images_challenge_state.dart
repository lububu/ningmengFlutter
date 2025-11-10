import 'package:flutter/cupertino.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:screenshot/screenshot.dart';

import '../../../bean/game_bean.dart';

class NetworkImagesChallengeState {
  NetworkImagesChallengeState() {
    ///Initialize variables
  }

  final TextEditingController inputController = TextEditingController();
  final FocusNode inputFocusNode = FocusNode();
  final ScreenshotController screenshotController = ScreenshotController();

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 是否是婴儿
  var inBaby = false.obs;

  /// 游戏信息
  var gameBean = Rx<GameBean?>(null);

  /// 是否提交答案
  var isSubmit = false.obs;

  /// 答案类型
  /// 0：未回答，1：错误，2：正确
  var answerType = 0.obs;

  /// 是否至少有一次答错
  var isAtLeastOnce = false.obs;

  /// 可以回答次数
  final int answerNum = 3;
  /// 隐藏或显示对应元素
  var isShowElement = true.obs;

  /// 输入的答案-输入框用
  var inputAnswer = "".obs;
  /// 输入的答案-显示用
  var ordinaryAnswer = ''.obs;
}
