import 'package:get/get.dart';
import 'package:mika/bean/album_detail_bean.dart';

class DripPhotoState {
  DripPhotoState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var curIndex = 0.obs;
  var photoList = RxList<AlbumDetailItemBean>();
  final isZoomed = false.obs;
}
