import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/core/utils/app_utils.dart';
import 'package:mika/main.dart';

import '../../../app.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import 'day_qa_main_have_state.dart';

class DayQaMainHaveLogic extends GetxController {
  final DayQaMainHaveState state = DayQaMainHaveState();

  UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    state.source.value =
        (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";
    print("渠道:${AppUtils.getChannel()}");
    final isHw = AppUtils.getChannel().toLowerCase() == "huawei";
    state.showRecommend.value = isHw && MySPUtil.get("is_recommend");
    state.subscription =
        App.eventBus.on<DayQaGetRefreshEvent>().listen((event) {
      onRefresh();
      state.scrollController.jumpTo(0);
    });

    state.subscriptionAll =
        App.eventBus.on<DayQaGetAllRefreshEvent>().listen((event) {
      onRefresh();
      state.scrollController.jumpTo(0);
    });

    doHttpToDayQuestionsList(isFirst: true);

    doHttpReadQuestion();
  }

  @override
  void onClose() {
    super.onClose();
    state.subscription.cancel();
    state.subscriptionAll.cancel();
    state.scrollController.dispose();
    state.easyRefreshController.dispose();
  }

  /// 已读消息
  doHttpReadQuestion() {
    if (globalStoreData.redPoint.hasNewQuestion.value) {
      Api.post((client) {
        return client.readQuestion();
      }).then((result) async {
        Get.find<UserManager>().loadRedPointData();
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }
  }

  /// 获取今日问答列表
  /// isFirst：是否首次进入
  doHttpToDayQuestionsList({bool isFirst = false}) {
    Api.post((client) {
      return client.getListQuestions(state.page.value, state.size.value);
    }, isShowDialog: isFirst, closeDelayed: 1000)
        .then((result) async {
      if (state.page.value == 1) {
        state.status.value = result!.status!;
        state.nextTime.value = result.nextTime!;
        state.qaList.value = result.questions ?? [];

        if (state.status.value == 1) {
          state.showTopWidgetType.value = 1;
        } else {
          state.nowDate.value =
              Jiffy.now().format(pattern: "yyyy-MM-dd HH:mm:ss");
          final jiffyNextDate =
              Jiffy.parse(state.nextTime.value, pattern: "yyyy-MM-dd HH:mm:ss");
          final jiffyNowDate =
              Jiffy.parse(state.nowDate.value, pattern: "yyyy-MM-dd HH:mm:ss");
          print("系统时间：${state.nowDate.value}---可领取时间：${state.nextTime.value}");
          print(
              "${jiffyNowDate.dateTime.millisecondsSinceEpoch > jiffyNextDate.dateTime.millisecondsSinceEpoch}");
          if (jiffyNowDate.dateTime.millisecondsSinceEpoch >
              jiffyNextDate.dateTime.millisecondsSinceEpoch) {
            // 当前时间大于（晚于）返回时间
            print("111111111");
            state.showTopWidgetType.value = 0;
          } else {
            print("222222222");
            state.showTopWidgetType.value = 1;
          }
        }
      } else {
        if (result!.questions!.isNotEmpty) {
          state.qaList.value.addAll(result.questions!);
          state.easyRefreshController.finishLoad();
        } else {
          state.easyRefreshController.finishLoad(IndicatorResult.success);
        }
      }
      state.qaList.refresh();

      if (isFirst) {
        var stateStr = "";
        if (state.status.value == 1) {
          switch (getAnswerState(0)) {
            case 0:
              stateStr = "领取后无人答题";
              break;
            case 1:
              stateStr = "己方答题完成";
              break;
            case 2:
              stateStr = "对方答题完成";
              break;
            case 3:
              stateStr = "双方答题完成不可领取";
              break;
          }
        } else {
          if (state.showTopWidgetType.value == 0) {
            stateStr = "可领取";
          } else if (state.showTopWidgetType.value == 1) {
            stateStr = "双方答题完成不可领取";
          } else {
            switch (getAnswerState(0)) {
              case 0:
                stateStr = "领取后无人答题";
                break;
              case 1:
                stateStr = "己方答题完成";
                break;
              case 2:
                stateStr = "对方答题完成";
                break;
              case 3:
                stateStr = "双方答题完成不可领取";
                break;
            }
          }
        }
        ssReportSSEEvent("daily_question1_im", parameters: {"state": stateStr});
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 下拉刷新
  onRefresh() async {
    state.page.value = 1;
    await doHttpToDayQuestionsList();
    state.easyRefreshController.finishRefresh(IndicatorResult.success);
    state.easyRefreshController.resetFooter();
  }

  /// 上拉加载
  onLoad() async {
    state.page.value = state.page.value += 1;
    await doHttpToDayQuestionsList();
  }

  /// 获取问题回答状态
  /// 0：双方未回答
  /// 1：己方已回答
  /// 2：对方已回答
  /// 3：双方已回答
  int getAnswerState(int index) {
    var mState = 0;
    var codes = state.qaList.value[index].answerCodes ?? [];
    if (codes.isNotEmpty) {
      if (codes.length == 2) {
        mState = 3;
      } else {
        if (codes.contains(userCenter.user?.code)) {
          mState = 1;
        } else {
          mState = 2;
        }
      }
    }
    return mState;
  }

  /// 获取Item背景图
  String getBgImge(int index) {
    var img = "";
    switch (getAnswerState(index)) {
      case 0:
        img = "assets/images/day_hava_item2.png";
        break;
      case 1:
        img = "assets/images/day_hava_item3.png";
        break;
      case 2:
        img = "assets/images/day_hava_item2.png";
        break;
      case 3:
        img = "assets/images/day_hava_item1.png";
        break;
    }
    return img;
  }

  /// 底部文案
  String bomText() {
    var text = '';
    if (state.status.value == 1) {
      text = '共同完成答题后，解锁新一轮题目呦';
    } else {
      if (state.showTopWidgetType.value == 0) {
        text = '快来开始你们的灵魂“拷问”吧';
      } else if (state.showTopWidgetType.value == 1) {
        text = '共同完成答题后，次日解锁新问答哦';
      }
    }
    return text;
  }
}
