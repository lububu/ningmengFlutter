import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../../bean/current_activity_bean.dart';
import '../../../bean/design_detail_bean.dart';

class WorkshopState {
  WorkshopState() {
    ///Initialize variables
  }

  /// 图纸工坊详情
  var detailBean = Rx<DesignDetailBean?>(null);

  /// 活动倒计时
  var countdownText = "".obs;

  /// 是否跳过动画
  var skipAnimation = false.obs;

  /// 下一次免费制作倒计时
  var midnightCountdownText = "".obs;

  /// 制作一次需要的图纸数量
  final int takeOneCount = 1;

  /// 制作十次需要的图纸数量
  final int takeTenCount = 10;
}
