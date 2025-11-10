import 'dart:async';

import 'package:get/get.dart';
import '../../bean/album_detail_bean.dart';


class DripDetailState {
  DripDetailState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var isDelete = false.obs;
  var titleName = ''.obs;
  var photoList = RxList<AlbumPictureBean>();
  var deleteList = RxList<int>();
}