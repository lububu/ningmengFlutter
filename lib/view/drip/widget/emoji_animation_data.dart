// 表情动画数据模型
import 'package:get/get.dart';

class EmojiAnimationData {
  var opacity = 0.0.obs;
  var scale = 0.0.obs;

  // 启动动画
  Future<void> startAnimation(int delayMs) async {
    await Future.delayed(Duration(milliseconds: delayMs));
    opacity.value = 1.0;
    scale.value = 1.0;
  }
}