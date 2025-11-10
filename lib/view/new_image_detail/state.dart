import 'package:get/get.dart';

import '../common/photo_data.dart';

class NewImageDetailState {
  NewImageDetailState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  var curIndex = 0.obs;
  var photoList = RxList<PhotoData>();
}
