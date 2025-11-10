import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/mood_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/date_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/home_matched_bottom.dart';
import 'package:mika/model/create_diary_mood_bean.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/drip/drip_home_state.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../app.dart';
import '../../event/home_refresh_event.dart';

class DripHomeLogic extends GetxController with GetTickerProviderStateMixin {
  late DripHomeState state;

  final UserManager userCenter = Get.find<UserManager>();
  late StreamSubscription<UserBean?> listener;
  var targetCode = "";

  void init() {
    // WidgetsBinding.instance.addObserver(this);
    Size screenSize = MediaQuery.of(Get.context!).size;
    super.onInit();

    ssReportSSEEvent("record_im");

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.screenWidth.value = screenSize.width;

    targetCode = userCenter.user?.other_user?.code ?? "";

    loadDiaryMoods();

    state.refreshDiarySubscription = App.eventBus.on<RefreshDiaryEvent>().listen((event) {
      loadDiaryMoods();
    });

    listener = userCenter.rxUser.listen((a) {
      loadDiaryMoods();
    });

    getDateStr();
    setOtherSideItem();
    setMySideItems();
    setWeekItems();
  }

  void close() {
    // WidgetsBinding.instance.removeObserver(this);
    state.refreshDiarySubscription.cancel();
    listener.cancel();
  }

  @override
  void onReady() {
    super.onReady();
    _startButtonAnimation();
  }

  /// 启动心情日记按钮动画
  void _startButtonAnimation() {
    // 立即启动按钮旋转动画（无延迟）
    state.buttonRotationAngle.value = 0.0; // 从0度开始

    Future.delayed(const Duration(milliseconds: 100), () {
      // 逆时针旋转45度（负值表示逆时针）
      state.buttonRotationAngle.value = -0.7854; // -π/4 弧度 ≈ -45度
    });
  }

  /// 启动心情日记表情动画
  void _startEmojiAnimations() {
    // 启动7个表情动画，每个间隔150ms
    for (int i = 0; i < state.emojiAnimations.length; i++) {
      state.emojiAnimations[i].startAnimation(i * 150);
    }
  }

  /// 关闭页面
  void closePage() {
    Future.delayed(const Duration(milliseconds: 100), () {
      // 逆时针旋转45度（负值表示逆时针）
      state.buttonRotationAngle.value = 0.0;
      Get.back();
    });
  }

  /// 对方日记列表
  /// 无日记图片路径：assets/images/home_riji_bg2.png
  void setOtherSideItem() {
    state.otherSideItems.value.clear();
    for (var value in state.weekStrs) {
      state.otherSideItems.value.add(CreateDiaryMoodBean(
          imgUrl: "assets/images/home_riji_bg2.png",
          isSelected: false,
          describe: value));
    }
  }

  /// 自己日记列表
  /// 无日记图片路径：assets/images/home_riji_bg2.png
  void setMySideItems() {
    state.mySideItems.value.clear();
    for (var value in state.weekStrs) {
      state.mySideItems.value.add(CreateDiaryMoodBean(
          imgUrl: "assets/images/home_riji_bg1.png",
          isSelected: false,
          describe: value));
    }

    for(var i = 0; i < getCurrentWeekDates().length; i++){
      state.mySideItems[i].time = '${getCurrentWeekDates()[i].year}-${getCurrentWeekDates()[i].month.toString().padLeft(2, '0')}-${getCurrentWeekDates()[i].day.toString().padLeft(2, '0')}';
    }
  }

  /// 星期列表
  /// 星期列表
  void setWeekItems() {
    final today = DateTime.now();
    final todayWeekday = today.weekday;

    // 创建新的weekItems，而不是每次都添加
    state.weekItems.clear();

    for (int i = 0; i < state.weekStrs.length; i++) {
      final weekdayIndex = i + 1; // 转换为对应的星期数字（1-7）

      state.weekItems.add(Container(
        width: 33.w,
        alignment: Alignment.center,
        child: Text(
          // 如果是今天的星期，显示"今天"，否则显示原始的星期文本
          weekdayIndex == todayWeekday ? "今" : state.weekStrs[i],
          style: TextStyle(
            fontSize: 10.sp,
            color: weekdayIndex == todayWeekday ? ColorUtil.color_F6BD5C : ColorUtil.color_908585,
          ),
        ),
      ));
    }
  }

  /// 绑定弹窗
  bool needShowBindDialog() {
    final isBind = userCenter.user?.isBindFriend() == true;
    if (isBind) {
      return false;
    }
    _showBindDialog();
    return true;
  }

  _showBindDialog() {
    Get.dialog(
      // backgroundColor: Colors.transparent,
      // enableDrag: false,
      barrierDismissible: true,
      const PopScope(
        canPop: true,
        child: HomeMatchedBottom(),
      ),
    );
  }

  /// 得到当前年月日
  void getDateStr() {
    DateTime now = DateTime.now();
    int year = now.year;
    String month = '${now.month.toString().padLeft(2, '0')}月';
    String day = now.day.toString().padLeft(2, '0');
    state.toDay.value = day;
    state.toYearMonth.value = '$year年$month';
  }

  /// 跳转创建日记页面-先动画
  void toCreateDiary(String index) {
    Get.toNamed(Routes.selectDiary, arguments: {"moodIndex": index});
  }

  /// 获取日记心情列表
  void loadDiaryMoods() async {
    var times = DateUtil.getFirsToLastWeek();
    var startTime = '${times[0]} 00:00:00';
    var endTime = '${times[1]} 23:59:59';

    List<MoodBean> owns = [];
    List<MoodBean> others = [];

    Api.post((client) {
      return client.listDiaryMood(startTime, endTime);
    }).then((result) {
      /*result?.items.forEach((value) {
        DateTime parsedDate = DateTime.parse(value.time);
        if (value.userCode == userCenter.user?.code) {
          owns.add(MoodBean(value.mood, parsedDate.weekday, value.time));
        } else {
          others.add(MoodBean(value.mood, parsedDate.weekday, value.time));
        }
      });

      if (others.length == 0 && owns.length == 0) {
        state.writeDiaryType.value = 0;
      } else if (others.length != 0 && owns.length == 0) {
        for (var vaule in others) {
          if (vaule.time.substring(0, 10) ==
              '${state.toYearMonth.value.replaceAll("年", "-").replaceAll("月", "-")}${state.toDay}') {
            state.writeDiaryType.value = 1;
            break;
          }
        }
      } else if (others.length == 0 && owns.length != 0) {
        for (var vaule in owns) {
          if (vaule.time.substring(0, 10) ==
              '${state.toYearMonth.value.replaceAll("年", "-").replaceAll("月", "-")}${state.toDay}') {
            state.writeDiaryType.value = 2;
            break;
          }
        }
      } else if (others.length != 0 && owns.length != 0) {
        var othersToday = false;
        var ownsToday = false;
        for (var vaule in others) {
          if (vaule.time.substring(0, 10) ==
              '${state.toYearMonth.value.replaceAll("年", "-").replaceAll("月", "-")}${state.toDay}') {
            othersToday = true;
            break;
          }
        }

        for (var vaule in owns) {
          if (vaule.time.substring(0, 10) ==
              '${state.toYearMonth.value.replaceAll("年", "-").replaceAll("月", "-")}${state.toDay}') {
            ownsToday = true;
            break;
          }
        }

        if (othersToday && !ownsToday) {
          state.writeDiaryType.value = 1;
        }
        if (!othersToday && ownsToday) {
          state.writeDiaryType.value = 2;
        }
        if (othersToday && ownsToday) {
          state.writeDiaryType.value = 3;
        }
      }
      if (state.writeDiaryType.value == 0 || state.writeDiaryType.value == 1) {
        _startEmojiAnimations();
      }
      _returnDiarySlogan();
      _setOtherDiaryMood(others);
      _setMyDiaryMood(owns);*/

      result?.items.forEach((value) {
        DateTime parsedDate = DateTime.parse(value.time);
        if (value.userCode == userCenter.user?.code) {
          owns.add(MoodBean(value.mood, parsedDate.weekday, value.time));
        } else {
          others.add(MoodBean(value.mood, parsedDate.weekday, value.time));
        }
      });

      final today = DateTime.now();
      final todayStart = DateTime(today.year, today.month, today.day);

      bool othersHasToday = others.any((v) =>
          DateTime.parse(v.time).isAfter(todayStart));

      bool ownsHasToday = owns.any((v) =>
          DateTime.parse(v.time).isAfter(todayStart));

      if (othersHasToday && ownsHasToday) {
        state.writeDiaryType.value = 3;
      } else if (othersHasToday) {
        state.writeDiaryType.value = 1;
      } else if (ownsHasToday) {
        state.writeDiaryType.value = 2;
      } else {
        state.writeDiaryType.value = 0;
      }

      // 触发动画和UI更新
      if (state.writeDiaryType.value == 0 || state.writeDiaryType.value == 1) {
        _startEmojiAnimations();
      }
      _returnDiarySlogan();
      _setOtherDiaryMood(others);
      _setMyDiaryMood(owns);

    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 设置对方心情
  void _setOtherDiaryMood(List<MoodBean> others) {
    setOtherSideItem();
    if (others.isNotEmpty) {
      for (var item in others) {
        _setOtherMoodImgToTime(item.moodStr, item.time, item.day - 1);
      }
    } else {
      state.otherSideItems.value?.forEach((value) {
        value.imgUrl = 'assets/images/home_riji_bg2.png';
      });
    }
    state.otherSideItems.refresh();
  }

  /// 设置自己心情
  void _setMyDiaryMood(List<MoodBean> owns) {
    setMySideItems();
    if (owns.isNotEmpty) {
      for (var item in owns) {
        _setMyMoodImgToTime(item.moodStr, item.time, item.day - 1);
      }
    } else {
      state.mySideItems.value?.forEach((value) {
        value.imgUrl = 'assets/images/home_riji_bg1.png';
      });
    }
    state.mySideItems.refresh();
  }

  /// 设置对方心情图片和时间
  void _setOtherMoodImgToTime(String moodStr, String time, int index) {
    state.otherSideItems.value[index].time = time;
    switch (moodStr) {
      case "烦躁":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_3.png';
        break;
      case "难过":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_2.png';
        break;
      case "平静":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_5.png';
        break;
      case "开心":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_7.png';
        break;
      case "幸福":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_1.png';
        break;
      case "疲倦":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_4.png';
        break;
      case "兴奋":
        state.otherSideItems.value[index].imgUrl =
            'assets/images/home_riji_d_6.png';
        break;
    }
  }

  /// 设置自己心情图片和时间
  void _setMyMoodImgToTime(String moodStr, String time, int index) {
    state.mySideItems.value[index].time = time;
    switch (moodStr) {
      case "烦躁":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img1.png';
        break;
      case "难过":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img2.png';
        break;
      case "平静":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img3.png';
        break;
      case "开心":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img4.png';
        break;
      case "幸福":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img5.png';
        break;
      case "疲倦":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img6.png';
        break;
      case "兴奋":
        state.mySideItems.value[index].imgUrl =
            'assets/images/home_riji_img7.png';
        break;
    }
  }

  /// 发送消息
  void sendMessage(String word) async {
    openChat(parameters: {"msg": word});
  }

  /// 返回日记标语
  void _returnDiarySlogan() {
    switch (state.writeDiaryType.value) {
      case 0:
        state.writeDiaryStr.value = "和Ta分享你的世界";
      case 1:
        state.writeDiaryStr.value = "和Ta分享你的世界";
      case 2:
        state.writeDiaryStr.value = "今日份美好已记录";
      case 3:
        state.writeDiaryStr.value = "今日双方日记已同步 默契百分百";
    }
  }

  /// 获取当前这一周的日期
  List<DateTime> getCurrentWeekDates({int firstDayOfWeek = 1}) {
    final today = DateTime.now();
    final startOfWeek = today.subtract(Duration(days: today.weekday - firstDayOfWeek));
    return List.generate(7, (index)
    => startOfWeek.add(Duration(days: index)));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      loadDiaryMoods();
    }
  }

}
