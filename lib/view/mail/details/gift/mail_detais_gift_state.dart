import 'package:get/get.dart';

import '../../../../bean/page_pack_messages_bean.dart';
import '../../../../bean/sign_contract_result.dart';

class MailDetaisGiftState {
  MailDetaisGiftState() {
    ///Initialize variables
  }

  /// 详情数据
  var bean = Rx<PagePackMessagesItem?>(null);

  /// 奖励列表
  var awards = <Awards>[].obs;

  /// 点击的的信件下标
  var index = 0.obs;

  /// 是否显示已领取
  var isShowGet = false.obs;

}
