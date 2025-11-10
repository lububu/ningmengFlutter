import 'package:get/get.dart';

class EggState {
  EggState() {
    ///Initialize variables
  }
  ///别人砸蛋的次数
  var otherClickCount = 0.obs;
  ///我砸蛋的次数
  var meClickCount = 0.obs;

  var totalCount = 0.obs;
  var tipsWord = "".obs;
}
