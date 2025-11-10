import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/ad_coupon_use_dialog.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/task_utils.dart';
import 'package:mika/utils/timeUtils.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/main/other/baby/baby_pay_dialog.dart';

import '../../../../bean/baby_task_bean.dart';
import '../../../../dialog/task_dialog.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../main.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/channel/method_channel_util.dart';
import '../../main/logic.dart';
import 'mika_born.dart';
import 'state.dart';

class BabyLogic extends GetxController {
  final BabyState state = BabyState();
  UserManager userManager = Get.find<UserManager>();
  List<BabyDayTask> allList = [];
  StreamSubscription? _listen;
  StreamSubscription? _userManagerChangeSubscription;
  var speedHours = 0;
  var hatchTime = DateTime.now();

  Timer? mTimer;

  @override
  void onInit() {
    super.onInit();
    final tips = [
      "{user_name}又不在家QAQ，我什么时候才能长大一点呢，这样无论{user_name}去哪儿都能陪着TA了",
      "只有变成大人才能跟{user_name}去更多地方吗？那我要努力快快长，就可以一直黏着{user_name}了~",
      "看星星、看花花....有好多想跟{user_name}一起做的事，可是还得长大一些才可以，拜托让我完成心愿吧！",
      "（哼着熟悉的调调）小小的Mika想长大，陪我的{user_name}到处逛，喜欢我的人都来帮忙，助力小Mika长大大",
      "有好多想和{user_name}一起做的事情呀，可惜现在只能想想，呜呜~真想一键长大，马上就能实现这些小心愿！",
      "快长大~快长大~变成家里可靠的存在，帮{user_name}分担家务事~",
      "我命由你不由天！{user_name}不想让我陪你做更多事情嘛（星星眼）快来助力我长大吧~",
      "第一，我不是笨蛋，我就想快点长大，第二，我没有很急，（突然二倍速）我就是想快点长大每时每刻都陪伴我{user_name}那咋了",
      "我的身体很好，可以扛米袋子，也可以扛煤气，就是扛不住想你，扛不住想完成任务帮助我快快长大的你（wink）",
      "{user_name}不是必需品啊，没必要天天粘在一起吧…窝趣又不做孵化任务帮我长大了，不想我长大陪伴TA们吗，我破防了。"
    ];
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    final lottie = Get.find<MainPageLogic>().state.currentDefaultAssets.value;
    state.lottie.value = lottie;

    state.tipsWord.value = replaceName(tips.random());
    _listen = userManager.todayTaskCache.listen(onTaskFinishChange);
    speedHours = userManager.user?.hatch?.speed_hours ?? 0;
    hatchTime = userManager.user?.hatch?.hatch_time != null
        ? DateTime.parse(userManager.user?.hatch?.hatch_time ?? "")
        : DateTime.now();
    _requestList();
    mTimer = Timer.periodic(const Duration(seconds: 1), timeTick);
    timeTick(mTimer!);
    _userManagerChangeSubscription = userManager.rxUser.listen(onUserChange);
    _calDay();
    ssReportSSEEvent("mika1_im", parameters: {"day": day});
  }

  _calDay() {
    ///yyyy-MM-dd
    final hatch_time = userManager.user?.hatch?.hatch_time;
    day = 0;

    ///将hatch_time转化为DateTime
    if (hatch_time != null) {
      final hatchTime = DateTime.parse(hatch_time);
      final now = DateTime.now();
      day = TimeUtils.calculateNaturalDayDifference(now, hatchTime);

      day++;
      day = max(1, day);
      day = min(3, day);
    }
  }

  onUserChange(UserBean? user) {
    speedHours = userManager.user?.hatch?.speed_hours ?? 0;
  }

  showList() {
    state.showList.value = true;
    // ssReportSSEEvent("mika1_task_page_im", parameters: {"day": day});
  }

  onTaskFinishChange(Map<String, int> cache) {
    _mergeList();
  }

  @override
  void onClose() {
    _listen?.cancel();
    mTimer?.cancel();
    _userManagerChangeSubscription?.cancel();
    super.onClose();
  }

  final totalTime = const Duration(days: 3).inMilliseconds;

  void timeTick(Timer timer) {
    var sur = totalTime -
        (DateTime.now().millisecondsSinceEpoch -
            hatchTime.millisecondsSinceEpoch);
    sur -= (speedHours * 60 * 60 * 1000);
    sur = (sur / 1000).toInt();
    if (sur <= 0) {
      timer.cancel();
      state.surplusHour.value = 0;
      state.surplusMin.value = 0;
      state.surplusSeconds.value = 0;
      showBornDialog();
      return;
    }

    state.surplusHour.value = (sur / 3600).toInt();
    state.surplusMin.value = ((sur / 60) % 60).toInt();
    state.surplusSeconds.value = (sur % 60).toInt();
    //将surplusTimeInSeconds格式化为00:00,要求分钟和秒都为两位数
  }

  var day = 0;

  _mergeList() {
    final List<BabyDayTask> todayList = [];
    final cache = userManager.todayTaskCache.value;
    for (var item in allList) {
      if (item.day != day) {
        continue;
      }
      final taskCacheKey = (item.type == "ad") ? "ad_baby" : item.type;
      final count = cache[taskCacheKey] ?? 0;
      item.completedNum = min(count, item.times ?? 0);
      todayList.add(item);
    }
    print("孵化界面合并数据:${todayList.length}");
    todayList.add(BabyDayTask(10000, "pay", "直接孵化", 1, 1000, day));
    state.todayList.value = todayList;
    final ad = todayList.firstWhereOrNull((item) => (item.type == "ad"));
    if (ad != null) {
      ssReportSSEEvent("ad_entrance_im",
          parameters: {"advertising_name": "孵化任务", "advertising_type": "激励"});
    }
  }

  void _requestList() {
    Api.post((client) {
      return client.listHatchTasks();
    }).then((value) {
      if (value != null) {
        final finishedIds = value.userTaskIds;
        value.items?.forEach((item) {
          item.finished = finishedIds?.contains(item.id) ?? false;
        });
        allList.clear();
        if (value?.items != null) {
          allList.addAll(value!.items!);
        }
        _mergeList();
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("请求孵化任务列表失败");
    });
  }

  showBornDialog() {
    ///孵化成功
    Get.dialog(MikaBorn(), barrierDismissible: false, useSafeArea: false)
        .then((v) {
      Get.back();
      Future.delayed(const Duration(milliseconds: 500), () {
        globalEvent().fire(FreshBabyTaskEvent());
      });
    });
  }

  takeTask(BabyDayTask task) {
    if (task.id == null) {
      return;
    }
    Api.post((client) {
      return client.finisHatchTask(task.id!);
    }).then((value) {
      if (value != null) {
        ssReportSSEEvent("ad_award_get", parameters: {
          "advertising_name": "孵化任务",
          "award": "缩短${task.hour}小时"
        });

        final inviter = userManager.user?.mika?.inviter ?? true;
        ssReportSSEEvent("mika1_task_page_ck", parameters: {
          "type": "领取奖励",
          "name": task.title,
          "role": inviter ? "咪" : "龟",
          "day": day
        });

        final hour = value.speed_hours ?? 0;
        speedHours += (task.hour ?? 0);
        userManager.user?.hatch?.speed_hours = speedHours;
        task.finished = true;
        state.todayList.refresh();
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_USER_INFO_CHANGE);
        MyToastUtil.showFormalToast("孵化时长缩短${task.hour}小时！");
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("领取失败拉:${e.toString()}");
    });
  }

//diary :记录心情日记   decoration:放置一个家具  question:完成一次Mika问答
// compelte_task:完成今日任务 chat:找ta哔哔一下 anniversary:添加纪念日
  todoTask(BuildContext context, BabyDayTask task) {
    final inviter = userManager.user?.mika?.inviter ?? true;
    ssReportSSEEvent("mika1_task_page_ck", parameters: {
      "type": "前往",
      "name": task.title,
      "role": inviter ? "咪" : "龟",
      "day": day
    });
    switch (task.type) {
      case "ad":
        canUseAdCoupon("孵化任务", (value) {
          if (value) {
            finishTask("ad_baby");
            ssReportSSEEvent('Ad_free_suc', parameters: {
              'advertising_name': '孵化任务',
              'number_remaining':
                  '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
            });
          } else {
            ssReportSSEEvent('ad_request_user', parameters: {
              'advertising_name': '孵化任务',
              'advertising_type': '激励广告'
            });
            AdUtils.showAdWithExtra('孵化任务', (model) {
              finishTask("ad_baby");
            }, (code, msg) {
              if (code != AdUtil.RESULT_CODE_JUMP) {
                MyToastUtil.showFormalToast("广告加载失败");
              }
            });
          }
        });

        break;
      case "diary":
        Get.toNamed(Routes.selectDiary);
        break;
      case "decoration":
        Get.until((rout) => (rout.settings.name == Routes.home));
        Get.find<MainPageLogic>().startDecoration();
        break;
      case "question":
        Api.post((client) {
          return client.getListQuestions(1, 10);
        }).then((result) async {
          final questionsList = result?.questions ?? [];
          if (questionsList.isNotEmpty) {
            Get.toNamed(Routes.dayQaMainHave);
          } else {
            Get.toNamed(Routes.dayQaMainNot);
          }
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
        break;
      case "complete_task":
        showTaskDialog(context);
        break;
      case "chat":
        openChat();
        break;
      case "anniversary":
        Get.toNamed(Routes.commemorate);
        break;
      case "pay":

        ///直接支付
        showBabyPayDialog(day).then((success) {
          if (success) {
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_USER_INFO_CHANGE);
            speedHours = 72;
            userManager.user?.hatch?.speed_hours = speedHours;
          }
        });
        break;
    }
  }
}
