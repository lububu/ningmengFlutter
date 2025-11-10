import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../bean/amway_list_bean.dart';

class MarketingSubmitState {
  MarketingSubmitState() {
    ///Initialize variables
  }

  final ShakeAnimationController animationController = ShakeAnimationController();

  /// 作品链接输入框控制器和焦点
  final TextEditingController inputController = TextEditingController();
  final FocusNode inputFocusNode = FocusNode();
  /// 作品链接-主页显示
  var ordinaryUrl = ''.obs;
  /// 作品链接-输入框用
  var inputUrl = ''.obs;
  /// 作品链接
  final worksUrl = 'url';

  /// 作品截图
  final worksImgStr = 'worksImg';
  var worksImgUrl = '点击上传作品截图'.obs;

  /// 主页截图
  var selectImgUrl = '点击上传主页截图'.obs;
  /// 主页截图
  final imgStr = 'img';

  /// 安利列表item
  var item = Rx<AmwayItem?>(null);
  /// 安利任务item
  var taskItem = Rx<AmwayItemTask?>(null);
  /// 是否显示审核失败弹窗
  var isShowFailed = ''.obs;


  /// 是否知晓
  var isKnow = false.obs;

}
