import 'package:get/get.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../bean/amway_list_bean.dart';

class MaketingPageViewState {
  MaketingPageViewState() {
    ///Initialize variables
  }

  /// 安利列表item
  var item = Rx<AmwayItem?>(null);

  /// 任务列表
  var taskList = <AmwayItemTask>[].obs;

  /// 平台名称
  var platformName = ''.obs;

  /// 是否点击去关注
  var isClickFollow = false.obs;
  /// 点击关注的index
  var followIndex = 0.obs;

}
