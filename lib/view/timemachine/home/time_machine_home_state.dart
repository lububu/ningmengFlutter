import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/mika_footstep_bean.dart';
import '../../../bean/mika_tales_bean.dart';
import '../../../bean/new_tale_bean.dart';

class TimeMachineHomeState {
  TimeMachineHomeState() {
    ///Initialize variables
  }

  /// viewpage控制器
  var pageController = PageController();

  /// viewpage数量
  var pageCount = 0.obs;

  /// viewpage下标
  var pageIndex = 0.obs;

  /// 成长足迹
  var newFootstepList = <MikaFootstepItems>[].obs;

  /// 故事
  var newTaleList = <MikaTalesItems>[].obs;
}
