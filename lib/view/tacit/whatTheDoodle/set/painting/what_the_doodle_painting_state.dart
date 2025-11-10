import 'package:get/get.dart';
import 'package:mika/bean/picture_question_set_bean.dart';

import '../../../../../bean/picture_question_bean.dart';
import '../../../../../bean/what_the_doodle_bean.dart';
import 'bean/drawing_operation_bean.dart';

class WhatTheDoodlePaintingState {
  WhatTheDoodlePaintingState() {
    ///Initialize variables
  }

  /// 画笔颜色
  var penColors = <WhatTheDoodleColorBean>[].obs;
  /// 当前选择的颜色
  var currentColor = 0xFF3C3C3C.obs;

  /// 画笔粗细
  var penSizes = <WhatTheDoodleSizeBean>[].obs;
  /// 当前选择的粗细
  var currentSize = 5.obs;
  /// 当前选择的粗细下标
  var currentSizeIndex = 1.obs;

  /// 当前选择类型 0：颜色  1：粗细
  var currentType = 0.obs;

  /// 当前操作（当前绘制）栈
  var undoStack = <DrawingOperationBean>[].obs;

  /// 重做（上一步）栈
  var redoStack = <DrawingOperationBean>[].obs;

  /// 清空前的状态快照
  var snapshotBeforeClear = <DrawingOperationBean>[].obs;

  /// 题目列表
  var pictureQuestions = <PictureQuestionItems>[].obs;

  /// 当前出题的下标
  var currentQuestionIndex = 0.obs;

  /// 出题对象
  var pictureQuestionSetBean = Rx<PictureQuestionSetBean>(PictureQuestionSetBean(false, []));

  /// 绘制列表
  var pictureList = <PictureQuestionSetItem>[].obs;

  /// 绘画区域大小
  double paintingAreaWidth = 0;
  double paintingAreaHeight = 0;
}
