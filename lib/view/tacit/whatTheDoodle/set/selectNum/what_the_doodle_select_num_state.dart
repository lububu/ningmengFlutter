import 'package:get/get.dart';

class WhatTheDoodleSelectNumState {
  WhatTheDoodleSelectNumState() {
    ///Initialize variables
  }

  /// 出题的数量
  final questionNumber = [1,2,3,4,5];

  /// 选择了的数量
  var selectNum = 1.obs;
}
