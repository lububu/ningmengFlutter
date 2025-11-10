import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../../bean/draw_hint_bean.dart';
import '../../../../bean/picture_question_submit_bean.dart';
import '../../../../bean/tacit_picture_detail_bean.dart';
import '../bean/animated_path.dart';

class WhatTheDoodleAnswerState {
  WhatTheDoodleAnswerState() {
    ///Initialize variables
  }

  final ShakeAnimationController inpuShakeAnimationController = ShakeAnimationController();

  final TextEditingController inputController = TextEditingController();
  final FocusNode inputFocusNode = FocusNode();

  /// 缓存key
  var cacheKey = "PictureDetail";

  /// 是否是婴儿
  var inBaby = false.obs;

  /// 是否调用提交接口
  var isSubmit = false.obs;

  /// 当前题剩余回答机会
  var chance = 5.obs;

  /// 输入内容长度
  var inputTextLength = 0.obs;

  /// 问题ID
  var questionId = 0.obs;

  /// 题目列表
  var pictureQuestions = <TacitPictureDetailQuestion>[].obs;

  /// 当前题的下标
  var currentQuestionIndex = 1.obs;

  /// SVG播放动画控制器
  late AnimationController drawingController;

  /// 路径对象
  var paths = <Path>[].obs;
  /// 存储画笔对象
  var paints = <Paint>[].obs;

  /// 答案记录
  var answerItems = <PictureQuestionSubmitItem>[].obs;

  /// 当前题的答案
  RxList<String> currentAnswers = <String>[].obs;

  /// 当前题的索引
  RxList<int> currentAnswerIndexes = <int>[].obs;

  /// 点击提示的数据
  var hintData = <DrawHintBean>[].obs;

  /// 用于手机绘制的显示尺寸
  var phoneDrawingWidth = 0.0.obs;
  var phoneDrawingHeight = 0.0.obs;
}
