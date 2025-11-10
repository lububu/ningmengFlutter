import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/date_util.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../app.dart';
import '../../bean/diary_mood_bean.dart';
import '../../bean/mood_bean.dart';
import '../../constant/ColorUtil.dart';
import '../../constant/mood.dart';
import '../../core/utils/my_toast_util.dart';
import '../../core/widget/datetime_picker/date_format.dart';
import '../../dialog/home_matched_bottom.dart';
import '../../event/home_refresh_event.dart';
import '../../model/create_diary_mood_bean.dart';
import '../../net/api.dart';
import '../../route/Routes.dart';
import '../../user/user_center.dart';
import 'home_state.dart';

class HomeLogic extends GetxController with WidgetsBindingObserver {
  final HomeState state = HomeState();
  final UserManager userCenter = Get.find<UserManager>();
  late StreamSubscription<UserBean?> listener;
  var targetCode = "";

  @override
  void onInit() {
    WidgetsBinding.instance.addObserver(this);
    Size screenSize = MediaQuery.of(Get.context!).size;
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.screenWidth.value = screenSize.width;

    targetCode = userCenter.user?.other_user?.code ?? "";

    _refreshHome();

    listener = userCenter.rxUser.listen((a) {
      _refreshHome();
    });

    getDateStr();
    setOtherSideItem();
    setMySideItems();
    setWeekItems();
  }

  /// 对方日记列表
  /// 无日记图片路径：assets/images/home_riji_bg2.png
  void setOtherSideItem() {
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
    for (var value in state.weekStrs) {
      state.mySideItems.value.add(CreateDiaryMoodBean(
          imgUrl: "assets/images/home_riji_bg1.png",
          isSelected: false,
          describe: value));
    }
  }

  /// 星期列表
  void setWeekItems() {
    for (var value in state.weekStrs) {
      state.weekItems.add(Container(
        width: 33.w,
        alignment: Alignment.center,
        child: Text(
          value,
          style: TextStyle(fontSize: 10.sp, color: ColorUtil.color_908585),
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
    // Get.bottomSheet(
    //   backgroundColor:Colors.transparent,
    //   enableDrag: false,
    //   const PopScope(
    //     canPop: true,
    //     child: HomeMatchedBottom(),
    //   ),
    // );
  }

  /// 刷新首页
  void _refreshHome() {
    log("刷新首页");
    _refreshMyinfo();
    loadDiaryMoods();
  }

  /// 刷新首页信息
  void _refreshMyinfo() {
    // 自己信息
    state.mName.value = userCenter.user?.name ?? '';
    state.mSex.value = userCenter.user?.gender ?? '';

    String mBirthday = userCenter.user?.birthday ?? '';
    late DateTime mDateTime;
    if (mBirthday != '') {
      mDateTime = DateTime.parse(
          "${mBirthday.substring(0, 4)}-${mBirthday.substring(5, 7)}-${mBirthday.substring(8, 10)}");
      state.mBirthday.value = "${DateUtil.getAgeByBri(mDateTime)}岁";
    } else {
      state.mBirthday.value = '未知';
    }

    state.mConstellation.value =
        (userCenter.user?.constellation?.isEmpty ?? true)
            ? '未知'
            : userCenter.user?.constellation ?? '';
    state.mHead.value = userCenter.user?.head ?? '';

    // 对方信息
    state.otherName.value = userCenter.user?.other_user?.name ?? '';

    String otherBirthday = userCenter.user?.other_user?.birthday ?? '';
    late DateTime otherDateTime;
    if (otherBirthday != '') {
      otherDateTime = DateTime.parse(
          "${otherBirthday.substring(0, 4)}-${otherBirthday.substring(5, 7)}-${otherBirthday.substring(8, 10)}");
      state.otherBirthday.value = "${DateUtil.getAgeByBri(otherDateTime)}岁";
    } else {
      state.otherBirthday.value = '未知';
    }

    state.otherConstellation.value =
        (userCenter.user?.other_user?.constellation?.isEmpty ?? true)
            ? '未知'
            : userCenter.user?.other_user?.constellation ?? '';
    state.otherHead.value = userCenter.user?.other_user?.head ?? '';

    // 领证信息
    String startTime = userCenter.user?.mika?.start_time ?? '';
    if (startTime != '') {
      state.receiveStr.value = Jiffy.parse(startTime.substring(0, 10))
          .format(pattern: 'yyyy年MM月dd日');
    }

    // 是否匹配
    state.isMatched.value = userCenter.user?.isBindFriend() == true;
    print("是否匹配${userCenter.user?.isBindFriend()}");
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

  /// 跳转创建日记页面
  void toCreateDiary(String index) {
    Get.toNamed(Routes.createDiary, arguments: {"moodIndex": index});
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
      result?.items.forEach((value) {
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
    if (others.isNotEmpty) {
      for (var item in others) {
        _setOtherMoodImg(item.moodStr, item.day - 1);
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
    if (owns.isNotEmpty) {
      for (var item in owns) {
        _setMyMoodImg(item.moodStr, item.day - 1);
      }
    } else {
      state.mySideItems.value?.forEach((value) {
        value.imgUrl = 'assets/images/home_riji_bg1.png';
      });
    }
    state.mySideItems.refresh();
  }

  /// 设置对方心情图片
  void _setOtherMoodImg(String moodStr, int index) {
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

  /// 设置自己心情图片
  void _setMyMoodImg(String moodStr, int index) {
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
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      word,
    );
    if (message == null) {
      MyToastUtil.showFormalToast("消息发送失败");
      return;
    }
    _realSendMessage(message);
  }

  /// 真实发送消息的地方
  void _realSendMessage(RCIMIWMessage message) async {
    // 0 代表调用成功 具体结果需要实现接口回调，非 0 代表当前接口调用操作失败
    int? code = -1;
    if (message.messageType == RCIMIWMessageType.text) {
      code = await App.engine?.sendMessage(message);
      log('发送文字消息:$code');
    }
    if (code == 0) {
      openChat();
    } else {
      MyToastUtil.showFormalToast("消息发送失败");
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      loadDiaryMoods();
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    state.subscription.cancel();
    listener.cancel();
    super.onClose();
  }
}
