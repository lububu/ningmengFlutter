import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../bean/tacit_picture_bean.dart';
import '../../../event/home_refresh_event.dart';

class DrawState {
  DrawState() {
    ///Initialize variables
  }

  late StreamSubscription<PaintingPageRefreshEvent> refreshSubscription;

  final RefreshController refreshController = RefreshController();

  final ScrollController drawScrollController = ScrollController();

  /// 你画我猜分页相关
  var picturePageSize = 6;
  var picturePageNum = 1.obs;
  var pictureBeanList = <TacitPictureItems>[].obs;
}
