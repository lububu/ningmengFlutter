import 'package:get/get.dart';

import '../../bean/album_list_bean.dart';

class DripMainState {
  DripMainState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var currPageValue = 0.0.obs;
  var pageHeight = 0.0.obs;
  var totalCount = 0.obs;
  var albumList = RxList<AlbumListItemBean>();
}