import 'package:get/get.dart';

import '../../../../bean/baby_task_bean.dart';

class BabyState {
  BabyState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var surplusHour = 00.obs;
  var surplusMin = 00.obs;
  var surplusSeconds = 00.obs;
  var tipsWord = "好想长大啊，长大后可以跟妈咪们一起看星星看月亮，可以一起玩更多的游戏最多45".obs;
  var showList = false.obs;
  var lottie = "".obs;
  RxList<BabyDayTask> todayList = RxList();
}
