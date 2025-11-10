import 'package:get/get.dart';

import '../../../bean/join_detail_bean.dart';

class CompetitionState {
  CompetitionState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 周赛详情数据
  var detailBean = Rx<JoinDetailBean?>(null);

  /// 活动倒计时
  var countdownText = "".obs;
}
