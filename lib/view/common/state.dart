import 'package:get/get.dart';
import 'package:mika/view/common/photo_data.dart';

class PhotoViewState {
  PhotoViewState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  var curIndex = 0.obs;
  var photoList = RxList<PhotoData>();
}
