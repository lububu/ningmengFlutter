import 'package:get/get.dart';

class GrowUpState {
  GrowUpState() {
    ///Initialize variables
  }

  ///我的图片索引
  var meIndex = RxList<int>();

  ///对方的图片索引
  var otherIndex = RxList<int>();

  ///我完成的图片索引
  var meFixIndex = RxList<int>();

  ///对方完成的图片索引
  var otherFixIndex = RxList<int>();

  var totalCount = 0.obs;

  var tipsWord = "".obs;

  var imgList = RxList<String>();


  var resultImg = "".obs;
  var levelWord = "幼年期".obs;

  var showGuide = false.obs;
}
