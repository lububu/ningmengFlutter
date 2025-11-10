
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../bean/tacit_questions_complete_bean.dart';

class QaGradingPapersCompleteState {
  QaGradingPapersCompleteState() {
    ///Initialize variables
  }

  final ScreenshotController screenshotController = ScreenshotController();

  /// 问题ID
  var id = 0.obs;

  /// 完成实体类
  var completeBean = Rx<TacitQuestionsCompleteBean?>(null);

  /// 是否是答题进来
  var isAnswer = "".obs;
}
