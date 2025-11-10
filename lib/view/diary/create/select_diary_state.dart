import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SelectDiaryState {
  SelectDiaryState() {
    ///Initialize variables
  }
  var statusBarHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;

  // 心情类型  1平静 2愉快 3疲倦 4幸福 5难过 6烦躁 7开心
  var stateType = 0.obs;

  // 传进来的心情
  var moodIndex = "".obs;

  // 传进来的日期
  var date = "".obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;

  var showAnimation = false.obs;

  /// 销毁标志位
  var isDisposed = false.obs;

  //获取心情类型的底图
  get stateTypeBgImg {
    switch (stateType.value) {
      case 1:
        return 'assets/images/dariy_mood_bg_calm.png';
      case 2:
        return 'assets/images/dariy_mood_bg_happyyk.png';
      case 3:
        return 'assets/images/dariy_mood_bg_tired.png';
      case 4:
        return 'assets/images/dariy_mood_bg_happiness.png';
      case 5:
        return 'assets/images/dariy_mood_bg_sad.png';
      case 6:
        return 'assets/images/dariy_mood_bg_irritable.png';
      case 7:
        return 'assets/images/dariy_mood_bg_happykx.png';
      default:
        return 'assets/images/dariy_mood_bg_calm.png';
    }
  }

  //获取心情类型的前景图
  get stateTypeImg {
    switch (stateType.value) {
      case 1:
        return 'assets/images/dariy_mood_calm.png';
      case 2:
        return 'assets/images/dariy_mood_happyyk.png';
      case 3:
        return 'assets/images/dariy_mood_tired.png';
      case 4:
        return 'assets/images/dariy_mood_happiness.png';
      case 5:
        return 'assets/images/dariy_mood_sad.png';
      case 6:
        return 'assets/images/dariy_mood_irritable.png';
      case 7:
        return 'assets/images/dariy_mood_happykx.png';
      default:
        return 'assets/images/dariy_mood_calm.png';
    }
  }

  //计算心情的说明
  get stateDescStr {
    switch (stateType.value) {
      case 1:
        return '平静的一天';
      case 2:
        return '兴奋的一天';
      case 3:
        return '疲倦的一天';
      case 4:
        return '幸福的一天';
      case 5:
        return '难过的一天';
      case 6:
        return '烦躁的一天';
      case 7:
        return '开心的一天';
      default:
        return '';
    }
  }

// 计算心情类型的起始位置
  get stateStartLeft {
    switch (stateType.value) {
      case 1:
        return 40.w;
      case 2:
        return 149.w;
      case 3:
        return 271.w;
      case 4:
        return 297.w;
      case 5:
        return 213.w;
      case 6:
        return 118.w;
      case 7:
        return 6.w;
      default:
        return 40.w;
    }
  }

// 计算心情类型的起始位置
  get stateStartTop {
    final topHeight = statusBarHeight.value + 70.h;
    switch (stateType.value) {
      case 1:
        return 38.w + topHeight;
      case 2:
        return 73.w + topHeight;
      case 3:
        return 88.w + topHeight;
      case 4:
        return 209.w + topHeight;
      case 5:
        return 239.w + topHeight;
      case 6:
        return 268.w + topHeight;
      case 7:
        return 287.w + topHeight;
      default:
        return 38.w + topHeight;
    }
  }

//获取需要传给创建页面的字符串
  get stateCreateStr {
    switch (stateType.value) {
      case 1:
        return "2";
      case 2:
        return "6";
      case 3:
        return "5";
      case 4:
        return "4";
      case 5:
        return "1";
      case 6:
        return "0";
      case 7:
        return "3";
      default:
        return "0";
    }
  }
}
