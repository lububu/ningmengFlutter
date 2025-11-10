import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:appinfo/appinfo_platform_interface.dart';
import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/material.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/new_interaction.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/audio/bg_audio_player_util.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/core/utils/app_config.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/net/api.dart';
import 'package:mika/pay/pay_utils.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/method_channel_util.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/main/main/other/share_decoration.dart';
import 'package:mika/view/main/main/sign/fail_view.dart';
import 'package:mika/view/main/main/sign/sign_dialog.dart';
import 'package:mika/view/main/other/sign_main_pull_down_widget.dart';
import 'package:mika/view/main/plan/decoration_plan_list_dialog.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/mine/mine_widget/MineReleaseLogoutDlalog.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../app.dart';
import '../../../bean/current_activity_bean.dart';
import '../../../bean/day_task_bean.dart';
import '../../../bean/mika_festivals_bean.dart';
import '../../../bean/point.dart';
import '../../../bean/sign_contract_result.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/audio/audio_player_util.dart';
import '../../../dialog/home_matched_bottom.dart';
import '../../../dialog/interaction/interaction_dialog_view_new.dart';
import '../../../dialog/mika_grow_up.dart';
import '../../../dialog/public_dialog.dart';
import '../../../dialog/version/version_update_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../event/message_event.dart';
import '../../../message/message_manager.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import '../../../utils/task_utils.dart';
import '../bean/store_data.dart';
import '../scene.dart';
import 'other/main_pop_handler.dart';
import 'state.dart';

class MainPageLogic extends GetxController {
  final MainPageState state = MainPageState();
  final UserManager userCenter = Get.find<UserManager>();
  final ScrollController scrollController = ScrollController();
  PageController pageController = PageController();
  final GlobalKey listKey = GlobalKey();
  final GlobalKey editKey = GlobalKey();
  final GlobalKey recordEnterKey = GlobalKey();

  /// 倒计时定时器
  Timer? _countdownTimer;

  ///编辑是否改变过
  final HashMap<String, GlobalKey<RoomState>> roomKey =
      HashMap<String, GlobalKey<RoomState>>();

  //拥有的所有家具
  var mAllInSceneFurniture = globalStoreData.mUserInfoState.mAllInScene;

  Timer? _autoScrollTimer;

  StreamSubscription? _subscription;
  StreamSubscription? _subscriptionFurniture;
  StreamSubscription? _subscriptionFurnitureInUse;
  StreamSubscription? _subscriptionSignChange;
  StreamSubscription? _subscriptionFestivalRefreshChange;
  int pageCount = 8;
  final durationTime = const Duration(minutes: 5).inMilliseconds;
  Timer? mTimer;
  List<StreamSubscription> _mEventSubscriptions = [];
  bool isResume = false;
  MainPopHandler popHandler = MainPopHandler();
  final lottiePaths = [
    "assets/lottie/baby/baby_daily_main1/data.json",
    "assets/lottie/baby/baby_daily_main2/data.json",
    "assets/lottie/baby/baby_daily_main3/data.json",
    "assets/lottie/baby/baby_daily_main4/data.json",
    "assets/lottie/baby/baby_daily_main5/data.json",
  ];
  var lastMikaNumber = "";
  var lastUserCode = "";
  StreamSubscription? _subscriptionTasks;

  /// 主题周赛轮播
  Timer? _competitionAutoPlayTimer;

  @override
  void onInit() {
    super.onInit();
    BgMusicHelper.play();
    PayUtils.handleAppPayPurchase();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.screenHeight.value = MediaQuery.of(Get.context!).size.height;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    userCenter.loadRedPointData();
    userCenter.doHttpGetListUserMika();
    scrollController.addListener(onScroll);
    _subscriptionFurniture =
        globalStoreData.mUserInfoState.mAllFurniture.listen((_) {
      print("刷新111");
      modifyStoreData();
    });
    _subscriptionFurnitureInUse =
        globalStoreData.mUserInfoState.mAllInScene.listen((_) {
      print("刷新222");
      modifyStoreData();
    });
    _subscription =
        globalStoreData.mUserInfoState.parentCates.listen(cateChange);
    cateChange(globalStoreData.mUserInfoState.parentCates);
    modifyStoreData();
    pageController.addListener(() {
      state.currentPage.value = pageController.page!.round();
    });
    userCenter.rxUser.listen((user) {
      onUserChange(user);
    });
    onUserChange(userCenter.user);
    _subscriptionSignChange ??=
        globalEvent().on<SignChangeEvent>().listen(onOtherSignChange);
    _subscriptionFestivalRefreshChange =
        App.eventBus.on<HomeFestivalRefreshEvent>().listen((event) {
      doFestivalLogic();
    });
    popHandler.loadFootStepsAndTales().then((_) {
      finishBaby();
    });
    regiestEvent();

    /// 检查版本更新
    versionUp();

    doHttpGetListRegardActivities();
    doHttpGetCurrentActivity();

    Future.delayed(const Duration(milliseconds: 3000), () {
      if (state.mikaAssets.value.isEmpty) {
        setMikaLottie(state.currentDefaultAssets.value, from: "开始");
      }
    });

    _reigestEvent();

    Future.delayed(const Duration(milliseconds: 3000), () {
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_ONLINE_FRESH);
      if (globalStoreData.redPoint.canShowRedPoint.value) {
        doHttpGetDayTasks();
      }
    });

    _subscriptionTasks = userCenter.todayTaskCache.listen(onTaskFinishChange);
    globalStoreData.toDayTaskList.listen((data) {
      meargeTask();
    });

    checkCanShowPositiveReview();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkAction();
      scrollToMikaRoom();
    });

    canAutoCloseChatDestroy();
    checkBreakOff();
  }

  checkBreakOff() {
    Api.post((client) => client.getBreakOffInfo()).then((value) {
      if (value != null) {
        showLogoutDialog(value).then((v) {});
      }
    }).catchError((e) {});
  }

  ///如果双方都不是vip，那么要强制关掉阅后即焚
  canAutoCloseChatDestroy() async {
    final isVip = globalStoreData.mProperty.value?.isVip() == true;
    final otherIsVip = globalStoreData.mProperty.value?.isOtherVip() == true;
    bool autoDestroyOpen =
        (globalStoreData.mUserInfoState.rxUser.value?.mika?.auto_destroy_time ??
                0) >
            0;
    if (!autoDestroyOpen) {
      return;
    }
    if (isVip || otherIsVip) {
      return;
    }
    Api.post((client) => client.endAutoDestroy()).then((result) {
      final data = result?.autoDestroyTime ?? 0;
      userCenter.modifyUserInfo(autoDestroyTime: data);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_USER_INFO_CHANGE);
    }).catchError((e) {
      MyToastUtil.showFormalToast("操作失败拉，稍后再试试呢");
    });
  }

  ///这儿请求只是为了获取mi圈红点状态
  requestMiCircle() {
    Api.post((client) {
      return client.topMoment();
    }).then((result) {
      if (result != null) {
        globalStoreData.redPoint.hasNewMiCircleFinish.value =
            result.hasFinished ?? true;
      } else {
        globalStoreData.redPoint.hasNewMiCircleFinish.value = true;
      }
    }).catchError((e) {
      print("获取米圈信息失败:${e.toString()}");
    });
  }

  scrollToMikaRoom() {
    final mikaIndexRoom =
        userCenter.mSceneHelper.state.mDecorationData.indexWhere((e) {
      final mika =
          e.roles.firstWhereOrNull((furniture) => furniture.type == "100");
      return mika != null;
    });
    if (mikaIndexRoom < 2) {
      return;
    }
    scrollController.jumpTo((mikaIndexRoom - 1) * 484.w);
  }

  test() async {
    Get.toNamed(Routes.mapPage);
    // Api.post((client) => client.testAddYoke());
    // showBlueGraphIntroDialog();
    // userCenter.mSceneHelper.addRoom(globalStoreData.mUserInfoState.mDecorationData.length );
  }

  showPlanDialog() {
    final roomKey = _findCurrentRoom();
    if (roomKey == null) {
      return;
    }
    final room = roomKey.currentState?.getRoom();
    if (room == null) {
      return;
    }
    final roles = [...room.roles];
    roles.removeWhere((e) => e.type == "100");
    final currentRoom = Room(
        roles: roles,
        id: room.id,
        type: room.type,
        height: room.height,
        width: room.width,
        sort: room.sort,
        diverHeight: room.diverHeight,
        locked: room.locked);
    exitRoleClick();

    ///当前房间
    showDecorationPlanListDialog(currentRoom);
  }

  shareDecoration() async {
    shareDecorationDialog();
  }

  checkAction() async {
    if ((userCenter.user?.fullLevel ?? -1) < 0) {
      return;
    }
    AppinfoPlatform.instance.getAppAction().then((value) {
      if (value.isEmpty) {
        return;
      }
      final conversationType = value["action"];
      if (conversationType == "PRIVATE" || conversationType == "PR") {
        openChat();
      } else if (conversationType == "GROUP" || conversationType == "GRP") {
        final targetId = value["extra"]?["targetId"];
        if (targetId == null) {
          return;
        }
        final id = int.parse(targetId);
        Api.post((client) {
          return client.tacitPerformDetail(id);
        }).then((result) async {
          if (result != null) {
            if (result?.status == 0) {
              Get.toNamed(Routes.tacitPage);
              Get.toNamed(
                Routes.actAndGuess,
                arguments: result,
              );
            } else if (result?.status == 1) {
              Get.toNamed(Routes.tacitPage);
              Get.toNamed(Routes.actAndGuessDetailResult, arguments: id);
            }
          }
        }).catchError((e) {});
      }
    });
  }

  ///看是否需要弹好评弹窗
  void checkCanShowPositiveReview() {
    if (AppConfig.isPositiveShow) {
      return;
    }
    final firstTime = AppConfig.firstInstallDate;
    final intervalDay = DateTime.now()
        .intervalOfNaturalDay(DateTime.fromMillisecondsSinceEpoch(firstTime));
    if (intervalDay <= 3) {
      return;
    }
    popHandler.addAward(Awards("market_record", priority: 0));
  }

  ///满周满月
  Future<void> checkFullWeekAndMonth() async {
    if (lastLevel < 1) {
      return;
    }
    final myFestivals = MySPUtil.get("myFestivals");
    if (null == myFestivals) {
      final festivalsBean = await Api.post((client) => client.listFestivals());
      if (null != festivalsBean && festivalsBean.items?.isNotEmpty == true) {
        popHandler.addAward(
            Awards("festival", otherData: festivalsBean, priority: 1));
      }
    }
  }

  ///离线收益
  requestOfflineData() async {
    if ((userCenter.user?.fullLevel ?? 0) < 0) {
      return;
    }
    final data =
        await Api.post((client) => client.offlineTime()).catchError((e) {});
    if (data != null && (data.award?.count ?? 0) > 0) {
      globalStoreData.offlineResult.value = data;
    } else {
      globalStoreData.offlineResult.value = null;
    }

    // globalStoreData.offlineResult.value = OfflineTimeResult(
    //     accrueTime: 100, award: Awards("fish", count: 10), maxFish: 40);
  }

  reportSSEvent() {
    var state = "";
    if (userCenter.user?.lestBoy() == true) {
      state = userCenter.user?.getLevelWord() ?? "";
    } else if (userCenter.user?.inSign() == true) {
      state = "未签约状态";
    } else if (userCenter.user?.inHatch() == true) {
      state = "未破壳状态";
    } else if (userCenter.user?.inBind() == true) {
      state = "未匹配状态";
    } else {
      state = "婴儿期";
    }
    ssReportSSEEvent("home_im", parameters: {"state": state});
  }

  void onUserChange(UserBean? user) {
    print("用户信息改变");
    if (user?.other_user == null) {
      print("用户信息改变1111111111");
      popHandler.clearPop();
    }
    if (user?.inSign() == true) {
      print("用户信息改变 清楚聊天");
      App.engine
          ?.clearMessages(
              RCIMIWConversationType.private,
              user?.other_user!.code ?? '',
              null,
              0,
              RCIMIWMessageOperationPolicy.localRemote)
          .then((_) {});
      App.engine?.clearUnreadCount(
        RCIMIWConversationType.private,
        user?.other_user!.code ?? '',
        null,
        DateTime.now().millisecondsSinceEpoch,
      );
      globalStoreData.redPoint.unReadChatCount.value = 0;
      if (Platform.isIOS) {
        AdUtil.appIconBadgeNumber(0).then((_) {});
      }
    }
    print("用户信息改变:${user}");
    userCenter.loadRedPointData();
    state.hasBind.value = (user?.isBindFriend() == true);
    state.hasSigned.value =
        (user?.mika?.level ?? 0) > 0 || (user?.hatch?.has_signed == true);
    state.yokeProgress.value = userCenter.user
            ?.yokeProgress(globalStoreData.mUserInfoState.levelUpBean) ??
        1.0;
    if (userCenter.user?.isBindFriend() == true &&
        userCenter.user?.hatch?.has_signed != true) {
      loadSignStatus();
    } else {
      mTimer?.cancel();
      state.meIsSign.value = true;
      state.otherIsSign.value = true;
    }
    if (user?.hatch?.has_hatched == true) {
      ///已破壳
    }

    _onLevelChange();
    state.levelUpAnimation.value =
        (user?.needLevelUp(globalStoreData.mUserInfoState.levelUpBean) == true);
    canShowLevelUpPage();
    final mikaNum = user?.mika?.mika_no ?? "";
    if (lastMikaNumber != mikaNum) {
      lastMikaNumber = mikaNum;
      onMikaChange();
    }
    onUserCodeChange();

    ///婴儿期及以上才可显示首页红点
    globalStoreData.redPoint.canShowRedPoint.value =
        (user?.lestBoy() ?? false) || (user?.inBaby() == true);
    if (globalStoreData.redPoint.canShowRedPoint.value &&
        globalStoreData.toDayTaskList.isEmpty) {
      doHttpGetDayTasks();
    }
    if ((user?.mika?.level ?? 0) >= 3) {
      state.mikaHead.value = assetPath('mika_head_3.png');
    } else if ((user?.mika?.level ?? 0) >= 2) {
      state.mikaHead.value = assetPath('mika_head_2.png');
    } else if ((user?.mika?.level ?? 0) >= 1) {
      state.mikaHead.value = assetPath('mika_head_1.png');
    } else {
      state.mikaHead.value = assetPath('mika_head_0.png');
    }
    state.canShowLockRoom.value = user?.canShowLockRoom() ?? true;
    if (user?.lestBoy() != true && state.showInteraction.value) {
      _exitInteraction();
    }

    checkFullWeekAndMonth();
  }

  onTaskFinishChange(Map<String, int> cache) {
    meargeTask();
  }

  canShowLevelUpPage() {
    if ((state.levelUpAnimation.value)) {
      popHandler.addAward(Awards("level_up", priority: 10), keepOne: true);
    }
  }

  forceFreshLottie() {
    print("强行刷新");
    // state.interactionBean.value = null;
    // if (userCenter.user?.lestBoy() != true) {
    //   _showDefaultMikaLottie();
    // }else{
    //   startLoopInteraction(durationIn: Duration.zero);
    // }
  }

  void meargeTask() {
    final List<ToDayTask> todayList = globalStoreData.toDayTaskList.value;
    todayList.forEach((element) {
      element.completedNum = min(
          userCenter.todayTaskCache.value[element.type] ?? 0,
          element.times ?? 0);
    });
    final task = todayList.firstWhereOrNull((element) =>
        element.isTaked == false &&
        ((element.completedNum ?? 0) >= (element.times ?? 0)));
    globalStoreData.redPoint.hasNewFinishTask.value = (task != null);
  }

  _reigestEvent() {
    _mEventSubscriptions.add(
        globalEvent().on<FreshBabyTaskEvent>().listen((event) => finishBaby()));
    _mEventSubscriptions
        .add(globalEvent().on<FreshDecorationEvent>().listen((event) {
      if (!state.inEdit.value) {
        userCenter.mSceneHelper.loadMyDecoration();
        return;
      }

      Get.dialog(PublicNetWorkProgressDialog(),
              barrierDismissible: false, name: 'LoadingDecorationDialog')
          .then((_) {
        MyToastUtil.showFormalToast("ta刚才装修完成噜");
        exitRoleClick();
        userCenter.mSceneHelper.loadMyDecoration();
      });

      Future.delayed(const Duration(seconds: 2), () {
        Get.until((page) => page.settings.name == Routes.home);
      });
    }));
  }

  ///mika改变
  onMikaChange() {
    state.interactionBean.value = null;
  }

  onUserCodeChange() {
    final userCode = userCenter.user?.code ?? "";

    if (lastUserCode == userCode) {
      return;
    }
    lastUserCode = userCode;
  }

  onScroll() {}

  calPhoneRedPoint() async {
    if ((userCenter.user?.fullLevel ?? 0) < 0) {
      return;
    }
    freshStoreGoodRedPoint();
    final todayIndex = DateTime.now().weekday - 1;
    Api.post((client) {
      return client.requestSignInfo();
    }).then((info) {
      globalStoreData.redPoint.todayIsNotSign.value =
          !(info?.days?.contains(todayIndex) ?? false);
    }).catchError((e) {});
  }

  void freshStoreGoodRedPoint() {
    final time = MySPUtil.get<int>(
            "store_goods_fresh_time_${userCenter.user?.mika?.mika_no ?? ""}") ??
        0;
    final freshSurplusTime =
        (3600 * 1000) - (DateTime.now().millisecondsSinceEpoch - time);
    if (freshSurplusTime <= 0 ||
        freshSurplusTime > const Duration(hours: 1).inMilliseconds) {
      globalStoreData.redPoint.hasNewFurniture.value = true;
    } else {
      Future.delayed(Duration(milliseconds: freshSurplusTime), () {
        globalStoreData.redPoint.hasNewFurniture.value = true;
      });
    }
  }

  regiestEvent() {
    final awardEvent = globalEvent().on<AwardFinishEvent>().listen((event) {
      print("奖励完成回调 ${event.awards?.footstep}");
      if (event.awards?.footstep?.id == 1) {
        showPullDown();
      }
      if (event.awards?.action == "showBabyEnd") {
        playBabyEndAnimation();
      } else if ("showUnLockAllToast" == event.awards?.action) {
        MyToastUtil.showFormalToast("mika全功能解锁啦 快去探索吧~");
        state.levelUpAnimation.value = true;
        Future.delayed(const Duration(milliseconds: 3000), () {
          state.levelUpAnimation.value = false;
        });
      }
    });
    _mEventSubscriptions.add(awardEvent);
  }

  onOtherSignChange(SignChangeEvent event) async {
    await userCenter.updateUserinfo();
    if (userCenter.user?.inSign() == true) {
      return;
    }
    MyToastUtil.showFormalToast("签约成功");
  }

  Future? babyTime;

  ///看是否需要直接进入幼儿期
  void finishBaby() {
    if (userCenter.user?.inBaby() != true) {
      return;
    }
    babyTime?.ignore();
    final totalTime = const Duration(days: 3).inMilliseconds;

    var speedHours = userCenter.user?.hatch?.speed_hours ?? 0;
    var hatchTime = userCenter.user?.hatch?.hatch_time != null
        ? DateTime.parse(userCenter.user?.hatch?.hatch_time ?? "")
        : DateTime.now();
    var sur = totalTime -
        (DateTime.now().millisecondsSinceEpoch -
            hatchTime.millisecondsSinceEpoch);
    sur -= (speedHours * 60 * 60 * 1000);
    sur = (sur / 1000).toInt();
    if (sur > 0) {
      babyTime = Future.delayed(Duration(seconds: sur), () {
        finishBaby();
      });
      return;
    }
    Api.post((client) {
      return client.startLevel();
    }).then((value) {
      if (value != null) {
        ssReportSSEEvent("mika1_suc");
        userCenter.user?.mika?.level = value.level;
        userCenter.rxUser.refresh();
      }
    }).catchError((onError) {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  onReady() {
    super.onReady();
  }

  loadSignStatus() {
    state.signStartTime.value =
        userCenter.user?.hatch?.start_sign_timestamp ?? 0;
    state.meIsSign.value = (userCenter.user?.inSign() == true)
        ? (userCenter.user?.hatch?.sign_codes
                ?.contains(userCenter.user?.code ?? "") ??
            false)
        : true;
    print("签约：${state.meIsSign}");
    state.otherIsSign.value = (userCenter.user?.inSign() == true)
        ? (userCenter.user?.hatch?.sign_codes
                ?.contains(userCenter.user?.other_user?.code ?? "") ??
            false)
        : true;
    if (userCenter.user?.hatch?.has_signed != true &&
        state.signStartTime.value > 0) {
      requestServiceTime();
    } else {
      state.surplusSignTime.value = 0;
    }
  }

  requestServiceTime() async {
    var serverTime = 0;
    try {
      final aaaa = await Api.postWithBase((client) {
        return client.time();
      });
      serverTime = aaaa?.timestamp ?? DateTime.now().millisecondsSinceEpoch;
    } catch (e) {
      print(e);
      serverTime = DateTime.now().millisecondsSinceEpoch;
    }
    final startTime = state.signStartTime.value;
    final time = serverTime;
    final surplusTimeInMilliseconds = durationTime - (time - startTime);
    state.signFailTime.value =
        DateTime.now().millisecondsSinceEpoch + surplusTimeInMilliseconds;
    mTimer?.cancel();
    mTimer = Timer.periodic(const Duration(seconds: 1), timeTick);
    timeTick(mTimer!);
  }

  timeTick(Timer timer) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final surplusTime = (state.signFailTime.value - now) / 1000;

    state.surplusSignTime.value = surplusTime;
    print("签约时间:${surplusTime}");
    if (surplusTime <= 0) {
      state.meIsSign.value = false;
      state.otherIsSign.value = false;
      timer.cancel();
      Get.back();
      showSignFailPage();
      ssReportSSEEvent("cont_over", parameters: {"over": false});
      state.surplusTime.value = "";
    } else {
      state.surplusTime.value =
          "${((surplusTime ~/ 60).toInt()).toString().padLeft(2, '0')}:${((surplusTime % 60).toInt()).toString().padLeft(2, '0')}";
    }
  }

  showSignPage() {
    final surplusTime = state.surplusSignTime.value;
    if (surplusTime <= 0) {
      ///开始签约
      Api.post((cl) => cl.startSign()).then((v) {
        userCenter.user?.hatch?.start_sign_timestamp =
            v?.start_sign_timestamp ?? 0;
        userCenter.user?.hatch?.has_signed = v?.has_signed;
        userCenter.user?.hatch?.sign_codes = v?.sign_codes;
        userCenter.rxUser.refresh();

        ///格式化time为yyyy-MM-dd HH:mm:ss

        // print("签约弹窗开始:${time.}");
        ssReportSSEEvent("home1_cont_page_im");
        Get.dialog(
          SignPage(),
          barrierDismissible: true,
          useSafeArea: false,
          barrierColor: ColorUtil.color_dialog_bg,
          transitionDuration: const Duration(milliseconds: 300),
        ).then((v) {});

        MessageManager.syncStatusMessage(MessageManager.MESSAGE_SIGN_CHANGE);
      });
    } else {
      ssReportSSEEvent("home1_cont_page_im");
      Get.dialog(SignPage(),
              useSafeArea: false,
              barrierDismissible: true,
              barrierColor: ColorUtil.color_dialog_bg,
              transitionDuration: const Duration(milliseconds: 300))
          .then((v) {});
    }
  }

  showPullDown() {
    ssReportSSEEvent("down_page_im");
    showDialog(
        barrierDismissible: false,
        useSafeArea: false,
        context: Get.context!,
        builder: (cont) => MainSignPullDownWidget(),
        barrierColor: ColorUtil.color_dialog_bg);
  }

  ///显示失败弹窗
  void showSignFailPage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.dialog(
        SignFailPage(),
        barrierDismissible: false,
        useSafeArea: false,
        transitionDuration: const Duration(milliseconds: 200),
        transitionCurve: Curves.easeIn,
        barrierColor: Get.theme.dialogTheme.backgroundColor,
      );
    });
  }

  /// 是否需要拦截点击跳转
  bool needInterceptClickAction() {
    final isBind = userCenter.user?.inBind() == true;

    ///未绑定，弹绑定
    if (isBind) {
      _showBindDialog();
      return true;
    }

    ///未签约，弹签约弹窗
    final isSign = userCenter.user?.inSign() == true;
    if (isSign) {
      showSignPage();
      return true;
    }

    ///未破蛋，弹破蛋提示
    final isHatch = userCenter.user?.inHatch() == true;
    if (isHatch) {
      MyToastUtil.showFormalToast("请先帮助宠物破壳吧");
      return true;
    }

    ///未孵化，孵化提示
    final needLevelUp = userCenter.needLevelUp();
    if (needLevelUp) {
      MyToastUtil.showFormalToast("mika好像要长脑子了，快去看看吧！");
      return true;
    }

    return false;
  }

  cateChange(List<ParentCates> parentCates) {
    state.parentCatList.clear();
    state.parentCatList.addAll(parentCates);
    if (state.selectParentCatID.value == 0 && parentCates.isNotEmpty) {
      parentCateSelect(parentCates.first);
    }
  }

  modifyStoreData() {
    _fillStoreFurniture();
  }

  @override
  void onClose() {
    scrollController.removeListener(onScroll);
    _subscription?.cancel();
    babyTime?.ignore();
    _subscriptionFurniture?.cancel();
    _subscriptionFurnitureInUse?.cancel();
    _subscriptionSignChange?.cancel();
    _subscriptionFestivalRefreshChange?.cancel();
    _mEventSubscriptions.forEach((element) => element.cancel());
    recycleInteractionTimer?.cancel();
    _subscriptionTasks?.cancel();
    cancelTimer();
    _countdownTimer?.cancel();
    state.competitionPageController.dispose();
    _competitionAutoPlayTimer?.cancel();
    super.onClose();
  }

  onPause() {
    ///页面不可见时
    print("页面：onPause");
    isResume = false;
    popHandler.resumeChange(false);
  }

  onResume() {
    ///页面再可见时
    print("页面：onResume");
    isResume = true;
    popHandler.resumeChange(true);
    //每次展示都上报一次
    // reportSSEvent();
  }

  getRoomKey(String roomId) {
    print("获取房间GlobalKey：${roomId}");
    if (roomKey.containsKey(roomId)) {
      return roomKey[roomId]!;
    }
    roomKey[roomId] = GlobalKey();
    return roomKey[roomId]!;
  }

  //编辑拖动时判断是否需要滚动列表
  void startAutoScroll(double dragY) {
    final screenHeight = Get.height;
    const edgeThreshold = 100.0;
    const scrollSpeed = 20.0;

    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      print("自动滚动");
      final currentOffset = scrollController.offset;
      var maxAutoScroll = scrollController.position.maxScrollExtent;
      if (state.canShowLockRoom.value) {
        maxAutoScroll -= 183.w;
      }
      if (currentOffset >= maxAutoScroll) {
        return;
      }
      if (dragY < edgeThreshold) {
        // 下边缘
        scrollController.jumpTo(min(scrollController.position.maxScrollExtent,
            currentOffset + scrollSpeed));
      } else if (dragY > screenHeight - edgeThreshold) {
        // 上边缘
        scrollController.jumpTo(max(0, currentOffset - scrollSpeed));
      }
    });
  }

  void stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  recycleCurrentRoom(BuildContext context) {
    showPublicDeteleDialog(context, "确认回收当前房间所有物品吗？", "取消", "确认", () {}, () {
      exitRoleClick();
      final room = _findCurrentRoom();
      final roles = room?.currentState?.getRoom()?.roles;
      if (roles != null) {
        roles.removeWhere((item) {
          if (item.justReplace() || item.type == "100") {
            return false;
          }
          mAllInSceneFurniture.remove(item);
          return true;
        });
      }
      userCenter.mSceneHelper.freshMyFurnitureUseCount();
      globalStoreData.mUserInfoState.mDecorationData.refresh();
      MyToastUtil.showFormalToast("回收成功");
    });
  }

  exitEdit(BuildContext context) {
    showPublicDeteleDialog(context, "确定不保存装修吗？", "直接退出", "我再想想", () {
      state.inEdit.value = false;
      state.inEditFurniture.value = null;
      state.inReplaceFurniture.value = null;
      userCenter.mSceneHelper.loadMyDecoration(forceReload: false);
      newAdd.clear();
    }, () {});
  }

  saveEdit() {
    exitRoleClick();
    state.inEdit.value = false;
    state.inEditFurniture.value = null;
    state.inReplaceFurniture.value = null;

    userCenter.mSceneHelper.saveDecoration();

    ///剔除没有真实添加成功的
    newAdd.removeWhere((item) => !(mAllInSceneFurniture.contains(item)));
    if (newAdd.isNotEmpty) {
      finishTask("decoration");
    }
    final roomCount = userCenter.user?.mika?.room ?? 1;
    final reportList = [];
    newAdd.forEach((element) {
      print("完成任务：${element.parentType}");

      ///完成装修任务
      finishTask("decoration_${element.parentType ?? 1}");
      //取出一级分类 和二级分类
      final parentType = element.parentType;
      final cateId = element.cateId;
      //找出父级的分类
      final cates = globalStoreData.mUserInfoState.parentCates.value
          .firstWhere((num) => num.id == parentType);
      //取出二级分类
      final cate = cates.cates.firstWhere((cate) => cate.id == cateId);
      print('取出的cate ${cate}');
      reportList.add({
        "first_type": element.cate?.parentCateName ?? cates.name,
        "second_type": element.cate?.name ?? cate.name,
        "name": element.name,
      });
    });
    if (reportList.isNotEmpty) {
      ssReportSSEEvent("adorn_furniture_use_suc", parameters: {
        "furniture_list": reportList,
        "room_number_suc": roomCount
      });
    }
    newAdd.clear();
  }

  deleteRoleClick() {
    final role = state.inEditFurniture.value;
    state.inEditFurniture.value = null;

    mAllInSceneFurniture.remove(role);
    lasEditRoom?.roles.remove(role);
    userCenter.mSceneHelper.freshMyFurnitureUseCount();
    mCurrentFurniture
        .forEach((e) => print("删除家具：${e.name}  ${e.count} ${e.usedCount}"));
    globalStoreData.mUserInfoState.mDecorationData.refresh();
  }

  mirrorRoleClick() {
    final role = state.inEditFurniture.value;
    print("镜像：${role?.mirrorChanged}");
    if (role == null) {
      return;
    }
    state.inEditFurniture.value?.mirrorChanged = !role.mirrorChanged;
    state.inEditFurniture.refresh();
  }

  Room? lasEditRoom;
  var notGivePocketMoney = false;

  ///角色点击
  onRoleClick(BuildContext context, Furniture role, Room? room) {
    print("角色点击111111");
    if (state.inEdit.value) {
      if (role.isEditable != true) {
        return;
      }
      if (role == state.inEditFurniture.value) {
        return;
      }
      exitRoleClick();
      if (role.justReplace()) {
        if (state.storeExpand.value) {
          state.storeExpand.value = false;
        }
        return;
      }

      final renderBox = context.findRenderObject() as RenderBox;
      final position = renderBox.localToGlobal(Offset.zero);
      role.fromStore = false;
      state.editGlobalPosition.value = Point(position.dx, position.dy);
      state.canSave.value = true;

      ///选中置顶
      if (room?.roles?.contains(role) == true) {
        room?.roles?.remove(role);
        room?.roles?.add(role);
      }

      startEdit(room, role);
      globalStoreData.mUserInfoState.mDecorationData.refresh();
    } else {
      if (role.click_url?.isNotEmpty == true) {
        role.isClicked = !role.isClicked;
        print("点击:${role.isClicked}");
        globalStoreData.mUserInfoState.mDecorationData.refresh();
        userCenter.mSceneHelper.saveDecoration();
        if (role.click_url?.isNotEmpty == true) {
          AudioPlayerUtil.playUrl(role.click_url!);
        }
      }
      if (role.type == "4") {
        ssReportSSEEvent("home_ck", parameters: {"home_ck_name": "邮箱"});
        if (needInterceptClickAction()) {
          return;
        }
        Get.toNamed(Routes.mail)?.then((value) {
          userCenter.loadRedPointData();
        });
      } else if (role.type == "100") {
        ssReportSSEEvent("mika_ck",
            parameters: {"state": userCenter.user?.getLevelWord()});
        if (userCenter.user?.inBaby() == true) {
          ///婴儿阶段
          Get.toNamed(Routes.babyPage);
        } else if (userCenter.user?.lestBoy()) {
          ///幼儿期以上
          if (userCenter.needLevelUp()) {
            ///需要升级
            Get.toNamed(Routes.growUp);
          } else {
            ///互动点击
            _handleInteractionClick();
          }
        }
      }
    }
  }

  _handleInteractionClick() async {
    if (fastClick()) {
      return;
    }
    final interactionBean = state.interactionBean.value;
    if (interactionBean != null) {
      ///处理没有具体的互动，只是首页mika做动画
      await showInterActionDialog();
    } else {
      state.interactionBean.value = null;
      await requestInteraction("点击");
      if (state.interactionBean.value == null ||
          state.interactionBean.value?.valid() != true) {
        MyToastUtil.showFormalToast("网络开小差喽");
      } else {
        await Future.delayed(const Duration(milliseconds: 500));
        showInterActionDialog();
      }
    }
  }

  showInterActionDialog() async {
    final interactionBean = state.interactionBean.value;
    if (interactionBean == null) {
      return;
    }
    final mikaIndexRoom =
        userCenter.mSceneHelper.state.mDecorationData.indexWhere((e) {
      final mika =
          e.roles.firstWhereOrNull((furniture) => furniture.type == "100");
      return mika != null;
    });
    final offset = (mikaIndexRoom > 1) ? (mikaIndexRoom - 1) * 450.w : 0;

    ///处理没有具体的互动，只是首页mika做动画
    scrollController.jumpTo(scrollController.position.pixels);

    scrollController.animateTo(450.w + offset - state.screenHeight.value / 2,
        duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    state.showInteraction.value = true;
    popHandler.forceInterrupt(true);
    await Future.delayed(const Duration(milliseconds: 510));
    showInteractionNewDialog().then((_) {
      _exitInteraction();
    });
  }

  _exitInteraction() {
    state.showInteraction.value = false;
    popHandler.forceInterrupt(false);
  }

  forceChangeInterAction() {}

  ///请求互动消息
  requestInteraction(String from) async {
    if (userCenter.user?.lestBoy() != true) {
      print("_clearInteraction:${from}");
      _clearInteraction();
      return;
    }
    final result = await Api.post((client) => client.getNewInteraction());
    notGivePocketMoney = false;
    if (result?.valid() == true) {
      startSetInteraction(result!);
    }
  }

  startSetInteraction(NewInteraction result) async {
    final lottieFile =
        await _downloadAssets(result?.animation?.animationUrl ?? "");
    state.interactionBean.value = result;
    if (lottieFile != null && lottieFile.endsWith("json")) {
      setMikaLottie(lottieFile, from: "互动");
    }
    if (result.valid() == true) {
      ///设置一个到期时间，到期后刷新新的互动去
      recycleInteractionTimer?.cancel();
      recycleInteractionTimer =
          Timer(Duration(milliseconds: result.getSurplusTime()), () async {
        await requestInteraction("倒计时");
      });
    }
  }

  Timer? recycleInteractionTimer;

  _clearInteraction() {
    state.interactionBean.value = null;
    setMikaLottie(state.currentDefaultAssets.value, from: "清除互动");
  }

  var lastLevel = -100;

  _onLevelChange() {
    final level = userCenter?.user?.fullLevel ?? -100;
    if (lastLevel == level) {
      return;
    }
    lastLevel = level;
    initDefaultMikaAssets(level);
    requestInteraction("等级改变:${lastLevel}");
    requestOfflineData();
    reportSSEvent();
    calPhoneRedPoint();
    doHttpGetCurrentActivity();
    doHttpGetListRegardActivities();
  }

  void initDefaultMikaAssets(int level) {
    if (level == 0) {
      state.currentDefaultAssets.value = lottiePaths.random();
      state.mikaAssets.value = state.currentDefaultAssets.value;
    } else if (level < 0) {
      state.mikaAssets.value = "";
      state.currentDefaultAssets.value = "";
    } else {
      requestMiCircle();
      final lastInteraction = MySPUtil.get<String>(
          "last_interaction_lottie_${userCenter?.user?.mika?.mika_no}");
      if (lastInteraction?.isNotEmpty == true) {
        state.currentDefaultAssets.value = lastInteraction!;
      } else {
        if (level > 2) {
          state.currentDefaultAssets.value =
              "assets/lottie/baby/default_4/data.json";
        } else if (level == 2) {
          state.currentDefaultAssets.value =
              "assets/lottie/baby/default_3/data.json";
        } else if (level == 1) {
          state.currentDefaultAssets.value =
              "assets/lottie/baby/default_1/data.json";
        }
      }
    }
  }

  String mLottie = "";

  setMikaLottie(String lottie, {String? from}) {
    print("设置动画  ${from ?? "无"}}:${lottie} == ${state.mikaAssets.value}....");
    if (state.mikaAssets.value == lottie) {
      return;
    }
    mLottie = lottie;
    final needMask = state.mikaAssets.value.isNotEmpty == true;
    if (needMask) {
      state.showInteractionChangeLottie.value = true;
      Future.delayed(const Duration(milliseconds: 3000), () {
        state.showInteractionChangeLottie.value = false;
      });
      Future.delayed(const Duration(milliseconds: 2000), () {
        state.mikaAssets.value = mLottie;

        print("设置动画 完成:${mLottie}");
        MySPUtil.set(
            "last_interaction_lottie_${userCenter?.user?.mika?.mika_no}",
            mLottie);
      });
    } else {
      print("设置动画 完成11:${lottie}");
      state.mikaAssets.value = mLottie;
      MySPUtil.set(
          "last_interaction_lottie_${userCenter?.user?.mika?.mika_no}", lottie);
    }
  }

  playBabyEndAnimation() {
    var lottie = "assets/lottie/baby/babyEnd/data.json";
    final level = userCenter?.user?.fullLevel ?? -100;
    if (level == 1) {
      lottie = "assets/lottie/baby/babyEnd/data.json";
    } else if (level == 2) {
      //少年
      lottie = "assets/lottie/baby/default_3/data.json";
    } else if (level == 3) {
      //青年
      lottie = "assets/lottie/baby/default_4/data.json";
    }
    showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return PopScope(
          canPop: true,
          child: MikaGrowUp(lottie),
        );
      },
    );
  }

  ///下载资源到本地，并解压到本地，返回解压后的文件夹地址
  Future<String?> _downloadAssets(String url) async {
    if (url.isEmpty) {
      return null;
    }
    try {
      ///url转为md5
      final dirName = crypto.md5.convert(utf8.encode(url)).toString();
      final tempDir = await getApplicationDocumentsDirectory(); // 获取系统缓存目录
      final lottieDirectory =
          Directory("${tempDir.path}/lottieCache/${dirName}");
      if (!lottieDirectory.existsSync()) {
        final file = await DefaultCacheManager().getSingleFile(url);
        lottieDirectory.createSync(recursive: true);

        try {
          final zipFile = await ZipFile.extractToDirectory(
            zipFile: file,
            destinationDir: lottieDirectory,
          );

          ///遍历文件夹
          final config = _findLottieConfig(lottieDirectory);
          if (config != null) {
            return config;
          }

          ///删除文件夹
          lottieDirectory.deleteSync(recursive: true);
          return null;
        } catch (e) {
          try {
            final zipFile = await ZipFile.extractToDirectory(
                zipFile: file,
                destinationDir: lottieDirectory,
                zipFileCharset: "GBK");

            ///遍历文件夹
            final config = _findLottieConfig(lottieDirectory);
            if (config != null) {
              return config;
            }

            ///删除文件夹
            lottieDirectory.deleteSync(recursive: true);
            return null;
          } catch (e) {
            lottieDirectory.deleteSync(recursive: true);
          }
        }
      } else {
        ///遍历文件夹
        final config = _findLottieConfig(lottieDirectory);
        if (config != null) {
          return config;
        }
        lottieDirectory.deleteSync(recursive: true);
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  ///递归文件夹直到找到.json文件
  String? _findLottieConfig(FileSystemEntity dir) {
    if (dir is File && dir.path.endsWith(".json")) {
      return dir.path;
    } else if (dir is Directory) {
      for (var file in dir.listSync()) {
        final path = _findLottieConfig(file);
        if (path != null) {
          return path;
        }
      }
    }
    return null;
  }

  ///替换一个只可替换物品
  ///@param room 房间
  ///@param sourceRole 原始角色
  ///@param newRole 新的角色
  replaceRole(Room room, Furniture sourceRole, Furniture newRole) {
    newRole.x = sourceRole.x;
    newRole.y = sourceRole.y;
    room.roles.removeWhere((item) => (item == sourceRole));
    room.roles.add(newRole);
    room.roles.sort((element1, element2) =>
        ((element1.level ?? 1) - (element2.level ?? 1)));
    globalStoreData.mUserInfoState.mDecorationData.refresh();
    newAdd.add(newRole);
    mAllInSceneFurniture.remove(sourceRole);
    mAllInSceneFurniture.add(newRole);
    if (newRole.url?.toLowerCase().endsWith("mp3") == true) {
      AudioPlayerUtil.playUrl(newRole.url!);
    }
  }

  void startEdit(Room? room, Furniture editRole) {
    lasEditRoom = room;
    state.inEditFurniture.value = editRole;
    state.inReplaceFurniture.value = null;
    state.storeExpand.value = false;
  }

  startDecoration() {
    if (needInterceptClickAction()) {
      return;
    }
    ssReportSSEEvent("adorn_im");
    state.inEdit.value = true;
    state.storeExpand.value = true;
    state.selectParentCatID.value = 0;
    parentCateSelect(globalStoreData.mUserInfoState.parentCates.first);
  }

  exitRoleClick() {
    final role = state.inEditFurniture.value;
    if (role != null) {
      if (state.canSave.value) {
        if (editPosition != null &&
            !(editPosition!.x == 0 && editPosition!.y == 0)) {
          role.x = editPosition!.x;
          role.y = editPosition!.y;
        }
        state.inEditFurniture.value = null;
        if (lasEditRoom != null &&
            targetRoom != null &&
            lasEditRoom?.id != targetRoom?.id) {
          lasEditRoom!.roles.remove(role);
          targetRoom!.roles.add(role);
        }
        globalStoreData.mUserInfoState.mDecorationData.forEach((rm) {
          stableSort(rm.roles, (o1, o2) {
            if (o1.type == "100") {
              o1.level = 100;
            }
            if (o2.type == "100") {
              o2.level = 100;
            }
            return ((o1.level ?? 0) - (o2.level ?? 0));
          });
        });
        globalStoreData.mUserInfoState.mDecorationData.refresh();

        final url = role.url ?? "";
        if (url.toLowerCase().endsWith("mp3")) {
          AudioPlayerUtil.playUrl(url);
        }
      } else {
        ///是点击仓库来的，这个时候要还原
        if (role.fromStore) {
          mAllInSceneFurniture.remove(role);
          lasEditRoom?.roles.remove(role);
          userCenter.mSceneHelper.freshMyFurnitureUseCount();
        }
        state.inEditFurniture.value = null;
      }
    }
    editPosition = null;
    targetRoom = null;
  }

  onDragStarted(Furniture role) {
    state.canSave.value = true;
    stopAutoScroll();
  }

  PointDouble? editPosition;
  Room? targetRoom;

  onDrag(BuildContext context, DragUpdateDetails details) {
    print("拖拽:");
    final dragBox = editKey.currentContext?.findRenderObject() as RenderBox?;
    if (dragBox == null) {
      return;
    }
    //编辑家具的起点在屏幕中的坐标
    final dragLTPoint = dragBox.localToGlobal(Offset.zero);
    targetRoom = null;
    for (var rk in roomKey.values) {
      final rkBox = rk.currentContext?.findRenderObject() as RenderBox?;

      final room = rk.currentState?.getRoom();
      if (rkBox == null || room == null) {
        continue;
      }
      //编辑家具在房间中的坐标
      final lt = rkBox!.globalToLocal(dragLTPoint);
      if (lt.dy < 0 || lt.dy > rkBox!.size.height) {
        continue;
      }
      targetRoom = room;
      editPosition?.x = lt.dx / 1.w;
      editPosition?.y = lt.dy / 1.w;
      if (room.canAcceptRole(state.inEditFurniture.value!,
          x: editPosition?.x, y: editPosition?.y)) {
        state.canSave.value = true;
      } else {
        state.canSave.value = false;
      }
      print("拖拽:${state.canSave.value}  ${room?.id}");
      break;
    }
    if (targetRoom == null) {
      state.canSave.value = false;
    }
    final y = details.globalPosition.dy;
    startAutoScroll(y);
  }

  onDragEnd(DraggableDetails details) {
    final realOffset = details.offset.translate(14, 14);
    state.editGlobalPosition.value = Point(realOffset.dx, realOffset.dy);
    // state.editPosition.value = realOffset;
    _autoScrollTimer?.cancel();
  }

  //父分类选择
  parentCateSelect(ParentCates parentCate) {
    if (state.selectParentCatID.value == parentCate.id) {
      state.storeExpand.value = true;
      return;
    }
    state.selectParentCatID.value = parentCate.id;
    state.catList.value = parentCate.cates;
    childCateSelect(0, force: true);
  }

  //子分类选择
  childCateSelect(int id, {bool force = false}) {
    if (state.selectCatID.value == id && !force) {
      state.storeExpand.value = true;
      return;
    }
    state.selectCatID.value = id;
    state.storeExpand.value = true;

    _fillStoreFurniture();
  }

  ///当前分类下的所有家具
  final mCurrentFurniture = <Furniture>[];

  _fillStoreFurniture() {
    final allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    if (allFurniture.isEmpty || state.selectParentCatID.value == 0) {
      mCurrentFurniture.clear();
      return;
    }
    final secondsCate = <int>[];
    if (state.selectCatID.value == 0) {
      secondsCate.addAll(state.catList.value.map((cat) => cat.id!));
    } else {
      secondsCate.add(state.selectCatID.value);
    }
    mCurrentFurniture.clear();
    mCurrentFurniture.addAll(allFurniture.where((item) {
      return secondsCate.contains(item.cateId);
    }));
    _freshCurrentStore();
  }

  ///刷新当前仓库的家具的状态
  _freshCurrentStore() {
    final hardFurniture =
        globalStoreData.mUserInfoState.mAllInScene.where((item) {
      print("======${item.justReplace()}  ${item.name}");
      return item.justReplace();
    }).toList();
    final group = hardFurniture.group((item) => item.type);
    print("刷新家具:${jsonEncode(group)}");
    state.furniture.clear();
    state.furniture.addAll(mCurrentFurniture.where((item) {
      ///只是替换的家具，要求都要显示在仓库
      if (item.justReplace()) {
        final typeInRoom = group[item.type] = group[item.type] ?? [];
        final needShow =
            typeInRoom.firstWhereOrNull((it) => item.id != it.id) != null;
        return needShow;
      }
      return (item.count > item.usedCount);
    }));

    ///计算state.furniture的页数，每页8个，不整除，也算一整页
    state.totalPage.value = (state.furniture.length / pageCount).ceil();
    print("刷新仓库家具");
    state.furniture.refresh();
  }

  GlobalKey<RoomState>? _findCurrentRoom() {
    for (var rk in roomKey.values) {
      final rkBox = rk.currentContext?.findRenderObject() as RenderBox?;

      final room = rk.currentState?.getRoom();
      if (rkBox == null || room == null) {
        continue;
      }
      final position =
          rkBox!.globalToLocal(Offset(100, state.screenHeight.value / 2));
      if (position.dy >= 0 && position.dy <= rkBox.size.height) {
        return rk;
      }
    }
  }

  ///新添加的家具,只是用来存储变化，以计算装修任务完成情况
  List<Furniture> newAdd = [];

  storeFurnitureClick(Furniture item) {
    exitRoleClick();
    print("添加家具:${item.justReplace()}  ${item.toJson().toString()}");
    if (item.justReplace()) {
      if (item.type == "0") {
        item.y = 134;
      }

      ///替换的不需要具体放到某个房间
      state.inEditFurniture.value = null;
      state.inReplaceFurniture.value = item;
      state.storeExpand.value = false;
      return;
    }
    final roomKey = _findCurrentRoom();
    if (roomKey == null) {
      return;
    }
    final room = roomKey.currentState?.getRoom();
    if (room == null) {
      print("拖拽 空");
      return;
    }
    item.usedCount++;
    final addItem = item.clone();
    addItem.x = 190 - addItem.width / 2;
    addItem.y = 300 - addItem.height / 2;
    addItem.fromStore = true;
    room.roles.add(addItem);
    mAllInSceneFurniture.add(addItem);
    final roomBox = roomKey.currentContext?.findRenderObject() as RenderBox?;
    final roomPosition = roomBox?.localToGlobal(Offset(addItem.x, addItem.y));
    state.editGlobalPosition.value =
        Point(roomPosition?.dx ?? 0, roomPosition?.dy ?? 0);
    state.canSave.value = room.canAcceptRole(addItem);
    startEdit(room, addItem);
    newAdd.add(addItem);
    globalStoreData.mUserInfoState.mAllFurniture.refresh();
    globalStoreData.mUserInfoState.mDecorationData.refresh();
  }

  /// 获取今日问答列表
  doHttpToDayQuestionsList() {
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
  }

  /// 获取每日任务（用于显示隐藏是否有新的未领取的任务小红点）
  doHttpGetDayTasks() {
    Api.post((client) {
      return client.getDayTasks();
    }).then((result) async {
      result?.transDecoration();

      final toDayTaskDate = MySPUtil.get("toDayTaskDate");
      final toDay = Jiffy.now().format(pattern: 'yyyy-MM-dd');
      if (toDay != toDayTaskDate) {
        globalStoreData.toDayTaskList.clear();
        globalStoreData.toDayTaskIdList.clear();
        userCenter.todayTaskCache.clear();
        MySPUtil.set("toDayTaskDate", toDay);
      }

      globalStoreData.toDayTaskList.value =
          result?.items?.where((e) => e.place == "task").toList() ?? [];
      globalStoreData.toDayTaskIdList.value = result?.userTaskIds ?? [];
      globalStoreData.toDayTaskList.refresh();
      globalStoreData.toDayTaskIdList.refresh();

      meargeTask();
    }).catchError((e) {});
  }

  _showBindDialog() {
    Get.bottomSheet(
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 300),
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: false,
      HomeMatchedBottom(),
    );
  }

  /// 跳转身份证
  toIdCarPage() {
    if (needInterceptClickAction()) {
      return;
    }
    Get.toNamed(Routes.idCar)?.then((_) {
      print("awegaw");
    });
  }

  addRoom(int index) {
    userCenter.mSceneHelper.addRoom(index);
    Future.delayed(const Duration(milliseconds: 200), () {
      scrollController.animateTo(scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    });
  }

  /// 节日逻辑
  void doFestivalLogic() {
    if (globalStoreData.festival.value != '') {
      final Map<String, dynamic> data =
          jsonDecode(globalStoreData.festival.value);
      state.mikaFestivalsBean.value = MikaFestivalsBean.fromJson(data);
      state.festivalIndex.value = 0;
      state.festivalName.value =
          state.mikaFestivalsBean.value?.items?[0].name ?? '';
      getFestivalImage(state.mikaFestivalsBean.value?.items?[0].type ?? '');
      if (state.indicators.isNotEmpty) {
        state.indicators.clear();
      }
      if (state.mikaFestivalsBean.value!.items!.length > 1) {
        for (var i = 0; i < state.mikaFestivalsBean.value!.items!.length; i++) {
          state.indicators.add(Obx(() => Container(
                width: 5.w,
                height: 5.w,
                margin: EdgeInsets.only(left: 2.w, right: 2.w),
                decoration: BoxDecoration(
                  color: state.festivalIndex.value == i
                      ? ColorUtil.color_F6BD5C
                      : ColorUtil.color_36F6BD5C,
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                ),
              )));
        }
      }
      state.indicators.refresh();

      if (state.mikaFestivalsBean.value!.items!.length > 1) {
        // 防止重复启动
        if (state.festivalTimer != null && state.festivalTimer!.isActive)
          return;
        state.festivalTimer = Timer.periodic(
          const Duration(seconds: 2),
          (timer) {
            if (state.festivalIndex.value <
                state.mikaFestivalsBean.value!.items!.length - 1) {
              state.festivalIndex.value += 1;
              state.festivalName.value = state.mikaFestivalsBean.value
                      ?.items?[state.festivalIndex.value].name ??
                  '';
              getFestivalImage(state.mikaFestivalsBean.value
                      ?.items?[state.festivalIndex.value].type ??
                  '');
            } else {
              state.festivalIndex.value = 0;
              state.festivalName.value =
                  state.mikaFestivalsBean.value?.items?[0].name ?? '';
              getFestivalImage(
                  state.mikaFestivalsBean.value?.items?[0].type ?? '');
            }
          },
        );
      }
    } else {
      cancelTimer();
    }
  }

  /// 取消节日定时器
  void cancelTimer() {
    state.festivalTimer?.cancel();
    state.festivalTimer = null;
    state.festivalIndex.value = 0;
  }

  /// 获取节日当前图片
  void getFestivalImage(String type) {
    switch (type) {
      case 'week':
        state.festivalImage.value = 'assets/images/main_festival_week.webp';
        break;
      case 'month':
        state.festivalImage.value = 'assets/images/main_festival_month.webp';
        break;
    }
  }

  /// 点击首页节日
  void clickFestival() {
    showRealFestivalDialog(
        state.mikaFestivalsBean.value!.items![state.festivalIndex.value],
        state.mikaFestivalsBean.value?.items?[state.festivalIndex.value].type ??
            '',
        (msg) {});
  }

  /// 获取图鉴列表
  doHttpGetIllustratedGuideList() {
    Api.post((client) {
      return client.listIllustration();
    }).then((result) async {
      // 保存所有数据
      state.allIllustratedList.value = result?.items ?? [];
      final obtainedIds = result?.obtainedIds ?? [];

      // 获取用户所有家具ID
      final userFurnitureIds = globalStoreData.mUserInfoState.mAllFurniture
          .map((f) => f.id)
          .toList();

      // 计算已集齐但未领取奖励的图鉴
      bool hasUnclaimed = false;
      for (final item in state.allIllustratedList) {
        // 检查是否集齐所有家具
        final isCollected =
            item.furnitureIds.every((id) => userFurnitureIds.contains(id));
        // 检查是否已领取奖励
        final isRewardTaken = obtainedIds.contains(item.id);
        // 如果集齐但未领取
        if (isCollected && !isRewardTaken) {
          // 找到一个就显示红点
          hasUnclaimed = true;
          break;
        }
      }
      // 更新红点状态
      globalStoreData.hasUnReceiveBlueprint.value = hasUnclaimed;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取心意列表
  doHttpGetListRegardActivities() {
    if (userCenter.user?.lestBoy() != true) {
      state.regardActivitieList.clear();
      state.regardActivitieList.refresh();
      return;
    }

    Api.post((client) {
      return client.listRegardActivities();
    }).then((result) async {
      state.regardActivitieList.value = result?.items ?? [];
      if (state.regardActivitieList.isNotEmpty) {
        state.regardActivitieCountdown.value =
            state.regardActivitieList[0].expire ?? 0;
        _startCountdown();
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 开始倒计时
  void _startCountdown() {
    // 立即更新一次
    _updateCountdown();
    // 每秒更新一次
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateCountdown();
    });
  }

  /// 更新倒计时文本
  void _updateCountdown() {
    if (state.regardActivitieList.isEmpty) return;

    final now = DateTime.now();
    final endTime = DateTime.fromMillisecondsSinceEpoch(
        state.regardActivitieList[0].expire!);

    // 计算剩余时间
    final difference = endTime.difference(now);

    // 格式化倒计时文本
    state.countdownText.value = _formatCountdown(difference);

    if (difference.isNegative || difference.inSeconds == 0) {
      // 活动结束，刷新数据
      _countdownTimer?.cancel();
      state.regardActivitieList.clear();
      state.regardActivitieList.refresh();
    }
  }

  /// 格式化倒计时文本
  String _formatCountdown(Duration duration) {
    if (duration.isNegative) {
      return "";
    }

    final totalSeconds = duration.inSeconds;

    // ≥1天
    if (totalSeconds >= 86400) {
      final days = totalSeconds ~/ 86400;
      final hours = (totalSeconds % 86400) ~/ 3600;
      return "${days.toString().padLeft(2, '0')}天${hours.toString().padLeft(2, '0')}时";
    }
    // ≥1小时
    else if (totalSeconds >= 3600) {
      final hours = totalSeconds ~/ 3600;
      final minutes = (totalSeconds % 3600) ~/ 60;
      return "${hours.toString().padLeft(2, '0')}时${minutes.toString().padLeft(2, '0')}分";
    }
    // ≥1分钟
    else if (totalSeconds >= 60) {
      final minutes = totalSeconds ~/ 60;
      final seconds = totalSeconds % 60;
      return "${minutes.toString().padLeft(2, '0')}分${seconds.toString().padLeft(2, '0')}秒";
    }
    // <1分钟
    else {
      return "$totalSeconds秒";
    }
  }

  /// 获取主题周赛
  doHttpGetCurrentActivity() {
    if (userCenter.user?.lestBoy() != true) {
      state.competitionList.clear();
      state.competitionList.refresh();
      stopCompetitionAutoPlay();
      return;
    }

    Api.post((client) {
      return client.currentActivity();
    }).then((result) async {
      // 获取所有缓存
      final designId = MySPUtil.get("design_id");
      final joinId = MySPUtil.get("join_id");
      final voteId = MySPUtil.get("vote_id");

      // 临时列表
      final tempList = <CurrentActivityItem>[];

      // 图纸工坊
      if (result?.design != null) {
        final currentDesignId = "design_${result?.design?.id}";
        if (designId == null || designId != currentDesignId) {
          result?.design?.isShowNew = true;
        }
        result?.design?.title = 'design';
        tempList.add(result!.design!);
      }

      // 主题周赛
      if (result?.join != null) {
        final currentJoinId = "join_${result?.join?.id}";
        if (joinId == null || joinId != currentJoinId) {
          result?.join?.isShowNew = true;
        }
        result?.join?.title = 'join';
        tempList.add(result!.join!);
      }

      // 人气投票
      if (result?.vote != null) {
        final currentVoteId = "vote_${result?.vote?.id}";
        if (voteId == null || voteId != currentVoteId) {
          result?.vote?.isShowNew = true;
        }
        result?.vote?.title = 'vote';
        tempList.add(result!.vote!);
      }

      state.competitionList.clear();
      state.competitionList.addAll(tempList);
      state.competitionList.refresh();

      if (state.competitionList.length > 1) {
        _startAutoPlay();
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 点击主题活动（周赛）
  void onClickCompetition(CurrentActivityItem item) {
    final designId = MySPUtil.get("design_id");
    final joinId = MySPUtil.get("join_id");
    final voteId = MySPUtil.get("vote_id");

    final currentDesignId = "design_${item.id}";
    final currentJoinId = "join_${item.id}";
    final currentVoteId = "vote_${item.id}";

    // 是否需要更新列表
    bool shouldUpdate = false;

    switch (item.title) {
      case "design":
        ssReportSSEEvent("home_ck", parameters: {
          "home_ck_name": "图纸工坊",
          "competition_name": item.name
        });
        if (designId == null || designId != currentDesignId) {
          MySPUtil.set("design_id", currentDesignId);
          shouldUpdate = true;
        }
        break;
      case "join":
        ssReportSSEEvent("home_ck", parameters: {
          "home_ck_name": "主题周赛",
          "competition_name": item.name
        });
        if (joinId == null || joinId != currentJoinId) {
          MySPUtil.set("join_id", currentJoinId);
          shouldUpdate = true;
        }
        break;
      case "vote":
        ssReportSSEEvent("home_ck", parameters: {
          "home_ck_name": "人气投票",
          "competition_name": item.name
        });
        if (voteId == null || voteId != currentVoteId) {
          MySPUtil.set("vote_id", currentVoteId);
          shouldUpdate = true;
        }
        break;
    }

    // 更新competitionList
    if (shouldUpdate) {
      for (var i = 0; i < state.competitionList.length; i++) {
        final activity = state.competitionList[i];

        if (activity.title == item.title && activity.id == item.id) {
          final updatedItem = CurrentActivityItem(
            activity.id,
            activity.name,
            activity.img,
            isShowNew: false,
            title: activity.title,
          );

          state.competitionList[i] = updatedItem;
          break;
        }
      }

      state.competitionList.refresh();
    }

    Get.toNamed(Routes.weeklyContestMainPage, arguments: {
      'pageName': item.title,
      'competitionList': state.competitionList
    })?.then((value) {
      doHttpGetCurrentActivity();
    });
  }

  /// 主题周赛启动自动轮播
  void _startAutoPlay() {
    _competitionAutoPlayTimer?.cancel();
    if (state.competitionList.length <= 1) return;

    _competitionAutoPlayTimer?.cancel();
    _competitionAutoPlayTimer =
        Timer.periodic(const Duration(seconds: 2), (timer) {
      _nextPage();
    });
  }

  /// 主题周赛切换到下一页
  void _nextPage() {
    if (!state.competitionPageController.hasClients) return;

    final currentPage = state.competitionPageController.page?.round() ?? 0;
    final nextPage = currentPage + 1;

    // 如果已经是最后一页，则平滑滚动到第一页（作为下一页）
    if (nextPage >= state.competitionList.length) {
      state.competitionPageController.animateToPage(
        0, // 滚动到第一页
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      state.competitionIndex.value = 0;
    } else {
      // 正常滚动到下一页
      state.competitionPageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      state.competitionIndex.value = nextPage;
    }
  }

  /// 主题周赛重置自动轮播（手动滑动后重新计时）
  void resetAutoPlayTimer() {
    _startAutoPlay();
  }

  /// 停止主题周赛自动轮播
  void stopCompetitionAutoPlay() {
    _competitionAutoPlayTimer?.cancel();
    _competitionAutoPlayTimer = null;
  }
}
