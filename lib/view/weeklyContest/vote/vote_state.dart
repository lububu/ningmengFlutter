import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../../bean/vote_detail_bean.dart';

class VoteState {
  VoteState() {
    ///Initialize variables
  }

  /// 人气投票详情数据
  var detailBean = Rx<VoteDetailBean?>(null);

  /// 活动倒计时
  var countdownText = "".obs;
}
