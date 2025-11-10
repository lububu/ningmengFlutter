import 'dart:async';

import 'package:get/get.dart';
import 'package:mika/event/home_refresh_event.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';

class CommemorateState {
  CommemorateState() {
    ///Initialize variables
  }

  late StreamSubscription<CommemorateRefreshEvent> subscription;

  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  ///纪念日列表
  var commemorateList = RxList<CommemorateItemsData>();
}
