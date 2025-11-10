import 'package:get/get.dart';

class DripCreateState {
  DripCreateState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var screenWidth = 0.0.obs;
  var screenHeight = 0.0.obs;
  var selectIndex = 1.obs;
  var coverIndex = 1.obs;
  var photoCount = 0.obs;
  var photoPath = ''.obs;
  var albumName = ''.obs;
  var newCoverPath = "".obs;
  var imgList = [].obs;

  var isEditPage = false.obs; //是否是编辑页面
  var isEdit = false.obs; //是否编辑了
}
