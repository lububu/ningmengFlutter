import 'package:get/get.dart';

import '../../../../../utils/Analytics.dart';
import 'what_the_doodle_select_num_state.dart';

class WhatTheDoodleSelectNumLogic extends GetxController {
  final WhatTheDoodleSelectNumState state = WhatTheDoodleSelectNumState();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("tacit_draw_im",parameters: {"page_name":"出题页(选择数量)"});
  }

  /// 选择出题数量
  void selectNum(int index) {
    state.selectNum.value = state.questionNumber[index];
  }
}
