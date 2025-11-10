import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/mika_footstep_by_time_bean.dart';

class AlreadyMonthAlbumState {
  AlreadyMonthAlbumState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 满月数据
  var mikaFestivalItem = Rx<MikaFestivalItem?>(null);

  /// 足迹
  var footprintList = <MikaFootstepByTimeItem>[].obs;

  /// 第一张照片和第一个云朵动画控制器
  late AnimationController firstPhotoToCloudAnimationController;
  /// 第一张照片和第一个云朵动画控制器（值）
  late Animation<double> firstPhotoToCloudAnimation;
  /// 第一张照片和第一个云朵透明度
  var firstPhotoToCloudOpacity = 0.0.obs;

  /// 当前云朵下标
  var cloudIndex = 0.obs;

  /// 第一个云朵文案
  final firstCloudStrs = [
    '魅力无穷的我闪亮登场！',
    '那个时候还有些拘谨',
    '对你们和人类世界都充满了好奇',
  ];
  /// 第一个云朵文案动画
  var firstCloudTextAnimation = false.obs;

  /// 第二个云朵文案
  final secondCloudStrs = [
    '每一分每一秒的瞬间！',
    '都是我们一起经历的美好',
    '谢谢你们选择我、陪伴我',
    '有你们在，熟悉人类世界也变得有趣起来'
  ];
  /// 第二个云朵文案动画
  var secondCloudTextAnimation = false.obs;
  /// 其他照片和第二个云朵动画控制器
  late AnimationController photoToSecondCloudAnimationController;
  /// 其他照片和第二个云朵动画控制器（值）
  late Animation<double> photoToSecondCloudAnimation;
  /// 其他照片和第二个云朵透明度
  var photoToSecondCloudOpacity = 0.0.obs;

  /// 下一页按钮动画控制器
  late AnimationController nextPageButAnimationController;
  /// 下一页按钮动画控制器（值）
  late Animation<double> nextPageButAnimation;
  /// 下一页翻页按钮透明度
  var nextPageButOpacity = 0.0.obs;
}
