import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../bean/diary_bean.dart';
import '../../../model/create_diary_mood_bean.dart';

class CreateDiaryState {
  CreateDiaryState() {
    ///Initialize variables
  }

  final ShakeAnimationController moodAnimationController =
      ShakeAnimationController();

  /// 日记标题控制器和焦点
  final TextEditingController titleController = TextEditingController(text: "");
  final FocusNode titleFocusNode = FocusNode();

  /// 日记内容控制器和焦点
  final TextEditingController contentController =
      TextEditingController(text: "");
  final FocusNode contentFocusNode = FocusNode();

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// 传进来的日期
  var dateStr = "".obs;

  /// 心情数据
  var moods = <CreateDiaryMoodBean>[].obs;

  // 传进来的来源
  // remind：从互动提醒进入
  var source = "".obs;

  /// 日记名称长度
  var titleLength = 0.obs;

  /// 日记内容长度
  var contentLength = 0.obs;

  /// 选择的心情
  var selectMoodStr = "".obs;

  /// 传进来的心情
  var defaultMoodIndex = 0.obs;

  /// 图片链接
  var imgUrl = "".obs;

  /// 是否保存日记
  var isSaveDiary = false.obs;

  /// 传进来的日记实体类
  var diaryItemBean = Rx<DiaryItemBean?>(null);

  /// 日记id
  var id = 0;

  /// 修改时用于比对的
  var comparisonTitleLength = 0;
  var comparisonContentLength = 0;
  var comparisonSelectMoodStr = "";
  var comparisonImgUrl = "";

  /// 今天日期
  var toDay = ''.obs;
  var toYearMonth = ''.obs;

  //获取心情距上的距离 从1开始
  double moodTopHeight(int index) {
    switch (index) {
      case 0:
        return 0;
      case 1:
        return 15.h;
      case 2 || 3 || 4:
        return 26.h;
      case 5:
        return 15.h;
      case 6:
        return 0;
    }
    return 10;
  }
}
