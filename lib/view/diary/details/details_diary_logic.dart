import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/Analytics.dart';

import '../../../app.dart';
import '../../../bean/diary_bean.dart';
import '../../../bean/diary_mood_bean.dart';
import '../../../bean/mood_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/utils/date_util.dart';
import '../../../core/widget/picture_overview/PictureOverview.dart';
import '../../../event/home_refresh_event.dart';
import '../../../message/message_manager.dart';
import '../../../model/create_diary_mood_bean.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import '../../common/photo_data.dart';
import 'details_diary_state.dart';

class DetailsDiaryLogic extends GetxController {
  final DetailsDiaryState state = DetailsDiaryState();
  UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    Size screenSize = MediaQuery.of(Get.context!).size;
    super.onInit();
    ssReportSSEEvent("diary_list_im",parameters: {"page_name":"列表页"});


    state.source.value = (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";
    state.diaryDate.value = (Get.arguments != null) ? (Get.arguments["diaryDate"] ?? "") : "";

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.screenWidth.value = screenSize.width;

    state.subscription = App.eventBus.on<DetalesDiaryEvent>().listen((event) {
      //_loadDiarysFromCalendar(true, isShow: true, isFirst: true);
    });

    focusNodeListener();
    setOtherSideItem();
    setMySideItems();
    setWeekItems();
    _loadDiarysFromCalendar(true, isShow: true, isFirst: true);
  }

  /*Future<void> _doHttpHideTypeMessage() async {
    final result = await Api.postWithBase((client) => client.hideTypeMessage("comment_diary"));
    if (result?.code == 200) {
      userCenter.loadRedPointData();
    }
  }*/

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
  }

  /// 星期列表
  void setWeekItems() {
    for (var value in state.weekStrs) {
      state.weekItems.add(Container(
        width: 33.w,
        alignment: Alignment.center,
        child: Text(
          value,
          style: TextStyle(
              fontSize: 12.sp,
              color: ColorUtil.color_54342F,
              fontWeight: FontWeight.w600),
        ),
      ));
    }
  }

  /// 焦点监听
  void focusNodeListener() {
    state.commentFocusNode.addListener(() {
      bool hasFocus = state.commentFocusNode.hasFocus;
      if (!hasFocus) {
        state.commentController.text = '';
      }
    });
  }

  /// 获取焦点
  void commentFocusNode(int index) {
    state.isFocusNode.value = true;
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(Get.context!).requestFocus(state.commentFocusNode);
    });
    state.commentIndex.value = index;
    update();
  }

  /// 获取日记列表-从日历gridview进入
  /// isFirst：是否首次进入
  Future<void> _loadDiarysFromCalendar(bool isDownward, {bool isShow = false, bool isFirst = false}) async {
    var newData = '';
    if(isFirst){
      newData = '${getNextDay(state.diaryDate.value).toString().substring(0,10)} 00:00:00';
    }else{
      newData = '${state.diaryDate.value.substring(0,10)} 00:00:00';
    }

    Api.post((client) {
      return client.listDiaryByMidTime(newData, isDownward, state.pageSize);
    }, isShowDialog: isShow).then((result) {
      if (result == null) return;

      // 去重
      List<DiaryItemBean> getNewItems(List<DiaryItemBean> existingList, List<DiaryItemBean> newItems) {
        final existingIds = Set<String>.from(existingList.map((e) => e.id.toString()));
        return newItems.where((item) => !existingIds.contains(item.id.toString())).toList();
      }

      if (isFirst && result.items.isNotEmpty) {
        if (state.diaryList.isNotEmpty) {
          final actuallyNewItems = getNewItems(state.diaryList, result.items);
          List<DiaryItemBean> mergedList = [...state.diaryList, ...actuallyNewItems];
          mergedList.sort((a, b) => a.time.compareTo(b.time));
          state.diaryList
            ..clear()
            ..addAll(mergedList);
        } else {
          state.diaryList.insertAll(0, result.items);
        }
        state.refreshControllerToDiaryGridView.refreshCompleted();
        state.refreshControllerToDiaryGridView.loadComplete();
      } else {
        if (isDownward) {
          String lastDate = "";
          String secondLastDate = "";
          if (state.diaryList.isNotEmpty) {
            lastDate = state.diaryList.last.time.substring(0, 10);
            if (state.diaryList.length >= 2) {
              secondLastDate = state.diaryList[state.diaryList.length - 2].time.substring(0, 10);
            }
          }

          String currentDate = DateTime.now().toString().substring(0, 10);
          if (lastDate == currentDate && secondLastDate == currentDate) {
            bool hasChanged = _hasDataChanged(state.diaryList, result.items);
            if (hasChanged) {
              // 有变化
              for (var newItem in result.items) {
                final index = state.diaryList.indexWhere((item) => item.id == newItem.id);
                if (index != -1) {
                  state.diaryList[index] = newItem;
                }
              }
              state.refreshControllerToDiaryGridView.loadNoData();
            } else {
              // 无变化
              state.refreshControllerToDiaryGridView.loadNoData();
            }
          } else if (result.items.isNotEmpty) {
            final actuallyNewItems = getNewItems(state.diaryList, result.items);

            if (actuallyNewItems.isNotEmpty) {
              state.diaryList.addAll(actuallyNewItems);
              state.refreshControllerToDiaryGridView.loadComplete();
            } else {
              state.refreshControllerToDiaryGridView.loadNoData();
            }
          } else {
            state.refreshControllerToDiaryGridView.loadNoData();
          }
        } else {
          // 下拉刷新逻辑
          if (result.items.isNotEmpty) {
            final actuallyNewItems = getNewItems(state.diaryList, result.items.reversed.toList());
            if (actuallyNewItems.isNotEmpty) {
              state.diaryList.insertAll(0, actuallyNewItems);
            }
          }
          state.refreshControllerToDiaryGridView.refreshCompleted();
          state.refreshControllerToDiaryGridView.loadComplete();
        }
      }
      state.diaryList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取日记列表
  /// isFirst：是否首次进入
  /*Future<void> _loadDiarys(
      {bool isFirst = false, bool isRefresh = false}) async {
    Api.post((client) {
      return client.listDiary(isRefresh ? 1 : state.pageNum.value,
          isRefresh ? 100 : state.pageSize);
    }, isShowDialog: isFirst)
        .then((result) {
      if (isRefresh) {
        state.refreshController.refreshCompleted();
        state.refreshController.loadComplete();
        state.diaryList.value = result!.items;
      } else {
        if (state.pageNum.value == 1) {
          state.refreshController.refreshCompleted();
          state.refreshController.loadComplete();
          state.diaryList.value = result!.items;
        } else {
          if (result!.items.isNotEmpty) {
            state.diaryList.value.addAll(result.items);
            state.refreshController.loadComplete();
          } else {
            // state.easyRefreshController.finishLoad(IndicatorResult.success);
            state.refreshController.loadNoData();
          }
        }
      }

      state.diaryList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }*/

  /// 判断数据是否发生变化
  bool _hasDataChanged(List<DiaryItemBean> existingList, List<DiaryItemBean> newItems) {
    for (var newItem in newItems) {
      final existingItem = existingList.firstWhereOrNull(
              (item) => item.id == newItem.id
      );

      // 找不到对应项表示有新数据
      if (existingItem == null) return true;

      // 检查重要字段是否有变化
      if (existingItem.name != newItem.name ||
          existingItem.content != newItem.content ||
          existingItem.image != newItem.image ||
          existingItem.mood != newItem.mood ||
          existingItem.comments.length != newItem.comments.length) {
        return true;
      }

      // 检查评论内容变化
      for (int i = 0; i < existingItem.comments.length; i++) {
        if (existingItem.comments[i].content != newItem.comments[i].content ||
            existingItem.comments[i].time != newItem.comments[i].time) {
          return true;
        }
      }
    }
    return false;
  }

  /// 得到自己心情
  String getMyImg(String moodStr) {
    var img = '';
    switch (moodStr) {
      case "烦躁":
        img = 'assets/images/home_riji_img1.png';
        break;
      case "难过":
        img = 'assets/images/home_riji_img2.png';
        break;
      case "平静":
        img = 'assets/images/home_riji_img3.png';
        break;
      case "开心":
        img = 'assets/images/home_riji_img4.png';
        break;
      case "幸福":
        img = 'assets/images/home_riji_img5.png';
        break;
      case "疲倦":
        img = 'assets/images/home_riji_img6.png';
        break;
      case "兴奋":
        img = 'assets/images/home_riji_img7.png';
        break;
    }
    return img;
  }

  /// 得到对方心情
  String getOherImg(String moodStr) {
    var img = '';
    switch (moodStr) {
      case "烦躁":
        img = 'assets/images/home_riji_d_3.png';
        break;
      case "难过":
        img = 'assets/images/home_riji_d_2.png';
        break;
      case "平静":
        img = 'assets/images/home_riji_d_5.png';
        break;
      case "开心":
        img = 'assets/images/home_riji_d_7.png';
        break;
      case "幸福":
        img = 'assets/images/home_riji_d_1.png';
        break;
      case "疲倦":
        img = 'assets/images/home_riji_d_4.png';
        break;
      case "兴奋":
        img = 'assets/images/home_riji_d_6.png';
        break;
    }
    return img;
  }

  /// 评论
  void commentDiarys() async {
    if (state.commentController.text.isNotEmpty) {
      if (state.commentLength.value == 300) {
        MyToastUtil.showFormalToast('不能超过300字呦');
      } else {
        Api.post((client) {
          return client.commentDiary(state.commentController.text,
              state.diaryList.value[state.commentIndex.value].id.toString());
        }).then((result) {
          DateTime now = DateTime.now();
          state.diaryList.value[state.commentIndex.value].comments.add(Comments(
              userCenter.user!.code!,
              state.commentController.text,
              now.toString().substring(0, 19)));

          lossFocusNode();

          state.diaryList.refresh();

          // state.easyRefreshController.callLoad();

          MessageManager.syncStatusMessage(MessageManager.MESSAGE_DIARY_FRESH);
          MyToastUtil.showFormalToast('发送成功~');
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
      }
    }
  }

  /// 删除日记
  void deleteDiary(int index) {
    showPublicDizzyDialog(Get.context!, '确定删除你的这段回忆吗？', '删除', '取消', () {
      Api.post((client) {
        return client.deleteDiary(state.diaryList.value[index].id);
      }).then((result) {
        state.diaryList.value.removeAt(index);
        state.diaryList.refresh();
        App.eventBus.fire(RefreshDiaryEvent());
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_DIARY_FRESH);
        MyToastUtil.showFormalToast('日记已删除');
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }, () {});
  }

  /// 跳转查看大图
  void toBigPicture(int index) {
    Navigator.push(
      Get.context!,
      MaterialPageRoute(
        builder: (context) => PictureOverview(
          imageItems: [state.diaryList.value[index].image],
          defaultIndex: 0,
          isShowIndex: false,
          pageChanged: (int index) {},
        ),
      ),
    );
  }

  /// 下拉刷新
  /*Future<void> onRefresh() async {
    state.pageNum.value = 1;
    await _loadDiarys();
  }*/

  /// 上拉加载
  /*Future<void> onLoad() async {
    state.pageNum.value = state.pageNum.value += 1;
    await _loadDiarys();
  }*/

  /// 跳转创建日记页面，进行修改
  void toCreateDiary(int index) {
    state.editIndex.value = index;
    var moodIndex;
    switch (state.diaryList.value[index].mood) {
      case "烦躁":
        moodIndex = '0';
        break;
      case "难过":
        moodIndex = '1';
        break;
      case "平静":
        moodIndex = '2';
        break;
      case "开心":
        moodIndex = '3';
        break;
      case "幸福":
        moodIndex = '4';
        break;
      case "疲倦":
        moodIndex = '5';
        break;
      case "兴奋":
        moodIndex = '6';
        break;
    }
    Get.toNamed(Routes.createDiary, arguments: {
      "moodIndex": moodIndex,
      "title": state.diaryList.value[index].name,
      "content": state.diaryList.value[index].content,
      "img": state.diaryList.value[index].image,
      "id": state.diaryList.value[index].id.toString(),
      "date": state.diaryList.value[index].time.substring(0,10),
      "bean": state.diaryList[index]
    })?.then((value) {
      state.pageNum.value = 1;
      var bean = value['bean'] as DiaryItemBean;
      state.diaryList.forEach((item){
        if(item.id == bean.id){
          item.name = bean.name;
          item.content = bean.content;
          item.image = bean.image;
          item.mood = bean.mood;
        }
      });
      state.diaryList.refresh();
    });
  }

  /// 失去焦点
  void lossFocusNode() {
    state.commentController.text = '';
    state.commentLength.value = 0;
    state.isFocusNode.value = false;
    state.commentFocusNode.unfocus();
  }

  @override
  void onClose() {
    state.commentController.dispose();
    state.refreshControllerToDiaryGridView.dispose();
    state.subscription.cancel();
    // state.easyRefreshController.dispose();
    // state.easyRefreshController.callRefresh();
    // state.easyRefreshController.callLoad();
    super.onClose();
  }

  /// 下拉（加载之后的数据）
  Future<void> onPullDown() async {
    print("滑动到顶部");
    /*DateTime previousDay = getPreviousDay(state.diaryList[0].time.substring(0,10));
    state.diaryDate.value = formatDate(previousDay);*/

    // 获取第一条记录的时间并减1秒
    /*final originalTime = state.diaryList[0].time;
    state.diaryDate.value = _adjustTime(originalTime, subtract: true);*/

    // 取当前列表第一条记录时间
    state.diaryDate.value = '${state.diaryList[0].time.substring(0,10)} 00:00:00';

    await _loadDiarysFromCalendar(false);
  }

  /// 上拉（加载之前的数据）
  /// isRefresh：true表示回来需要刷新、false表示正常
  Future<void> onPullUp() async {
    print("滑动到底部");

    // 取当前列表最后一条记录时间
    state.diaryDate.value = '${state.diaryList[state.diaryList.length - 1].time.substring(0,10)} 00:00:00';

    // 获取最后一条记录的时间并加1秒
    /*final originalTime = state.diaryList[state.diaryList.length - 1].time;
    state.diaryDate.value = _adjustTime(originalTime, subtract: false);*/

    await _loadDiarysFromCalendar(true);
  }

  /// 计算指定日期的前一天
  DateTime getPreviousDay(String dateString) {
    // 将字符串解析为 DateTime 对象
    DateTime date = DateTime.parse(dateString);
    // 计算前一天
    return date.subtract(const Duration(days: 1));
  }

  /// 计算指定日期的后一天
  DateTime getNextDay(String dateString) {
    // 将字符串解析为 DateTime 对象
    DateTime date = DateTime.parse(dateString);
    // 计算后一天
    return date.add(const Duration(days: 1));
  }

  /// 格式化日期为 "YYYY-MM-DD"
  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  /// 时间调整工具方法
  String _adjustTime(String dateTimeStr, {bool subtract = false}) {
    // 解析原始时间
    final dateTime = DateTime.parse(dateTimeStr);

    // 根据参数加减1秒
    final adjustedTime = subtract ?
    dateTime.subtract(const Duration(seconds: 1)) :
    dateTime.add(const Duration(seconds: 1));

    // 格式化为原始格式的字符串
    return "${adjustedTime.year.toString().padLeft(4, '0')}"
        "-${adjustedTime.month.toString().padLeft(2, '0')}"
        "-${adjustedTime.day.toString().padLeft(2, '0')} "
        "${adjustedTime.hour.toString().padLeft(2, '0')}"
        ":${adjustedTime.minute.toString().padLeft(2, '0')}"
        ":${adjustedTime.second.toString().padLeft(2, '0')}";
  }

}
