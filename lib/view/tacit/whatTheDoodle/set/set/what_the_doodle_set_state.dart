import 'package:get/get.dart';

import '../../../../../bean/picture_question_bean.dart';

class WhatTheDoodleSetState {
  WhatTheDoodleSetState() {
    ///Initialize variables
  }

  /// 出题数量
  var num = 1.obs;

  /// 是否同意Mika制作组征集使用
  var isAgree = true.obs;

  /// 题目列表
  var pictureQuestionItems = <PictureQuestionItems>[].obs;

  /// 选择的题目数量
  var selectedCount = 0.obs;

}
