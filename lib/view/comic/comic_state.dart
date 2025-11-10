import 'package:get/get.dart';

import '../../bean/mika_tales_bean.dart';

class ComicState {
  ComicState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 每张图片的透明度（0.0 完全透明，1.0 不透明）
  var opacityList = [0.0, 0.0, 0.0, 0.0].obs;

  /// 是否正在播放动画
  var isAnimating = true.obs;

  /// 默认动画时长为 4 秒
  Duration duration = const Duration(seconds: 4);

  /// 故事ID
  var taleId = 0.obs;

  /// 是否是从身份证进入
  var isIdCar = "".obs;

  /// 漫画
  var awards = Rx<MikaTalesItems?>(null);


}
