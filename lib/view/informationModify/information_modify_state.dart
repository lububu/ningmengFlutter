import 'package:get/get.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

class InformationModifyState {
  InformationModifyState() {
    ///Initialize variables
  }

  /// 组件动画控制器
  final ShakeAnimationController birthdayAnimationController =
      ShakeAnimationController();
  final ShakeAnimationController constellationAnimationController =
      ShakeAnimationController();

  /// 屏幕宽度
  var screenWidth = 1000.0;

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 昵称
  var name = ''.obs;

  /// 性别
  var sex = '女'.obs;

  /// 生日
  var birthday = ''.obs;

  /// 领证日期
  var receiveDate = ''.obs;

  /// 星座
  var constellation = ''.obs;

  /// 是否修改了资料
  var isUpInformation = false.obs;
}
