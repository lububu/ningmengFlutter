import 'package:get/get.dart';
import 'package:mika/view/drip/drip_upload_data.dart';


class DripUploadState {
  DripUploadState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var changeToToday = false.obs;
  var photoList = RxList<DripUploadData>();
}