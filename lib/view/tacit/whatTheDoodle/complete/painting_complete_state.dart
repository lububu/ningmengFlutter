import 'dart:ui';

import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../bean/tacit_picture_detail_bean.dart';
import '../bean/animated_path.dart';

class PaintingCompleteState {
  PaintingCompleteState() {
    ///Initialize variables
  }

  /// 问题ID
  var id = 0.obs;

  /// 题目列表
  var pictureQuestions = <TacitPictureDetailQuestion>[].obs;

  /// 当前题的UserCode
  var currentUserCode = "".obs;
  /// 当前题的得分
  var currentScore = 0.obs;

  /// SVG播放动画控制器
  late AnimationController drawingController;
  /// 路径对象
  var allPaths = <List<Path>>[].obs;
  ///  存储画笔对象
  var allPaints = <List<Paint>>[].obs;

  /// 你画我猜详情Bean
  var tacitPictureDetailBean = Rx<TacitPictureDetailBean?>(null);

}
