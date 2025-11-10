import 'package:get/get.dart';

import '../../bean/sign_contract_result.dart';

class MineState {
  MineState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  final qqCode = "".obs;

  /// 弹窗的次数
  var showGainRewardsDialogNumber = 0.obs;

  /// 兑换奖品的个数
  var awardsList = <Awards>[].obs;
}
