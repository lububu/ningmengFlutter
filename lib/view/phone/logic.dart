import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mika/bean/phone_store.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/cache/cache_manager.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:mika/view/phone/data/mi_circle_list_data.dart';
import 'package:mika/view/phone/widget/phone_fresh_ad_coupon_dialog.dart';
import 'package:mika/view/utils/global_utils.dart';

import '../../bean/offline_time_result.dart';
import '../../bean/sign_info.dart';
import '../../core/audio/audio_player_util.dart';
import '../../route/Routes.dart';
import '../../utils/channel/method_channel_util.dart';
import '../main/bean/store_data.dart';
import 'state.dart';

class PhoneLogic extends GetxController {
  final PhoneState state = PhoneState();
  final UserManager userManager = Get.find<UserManager>();
  StreamSubscription? _subscription;
  Timer? mTimer;
  final allGoods = <Furniture>[];

  var lastFreshVideoTime = 0;
  var forceInterceptBack = false;

  ///直播资源数量
  int liveCount = 3;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map) {
      state.forceShowGoodsPage.value =
          (arguments["force_show_goods_page"] == "true");
    }
    var level = Get.find<UserManager>().user?.fullLevel ?? 0;
    state.liveRewardMultiple.value =
        globalStoreData.globalConfig.value?.liveRewardMultipleByLevel?[level] ??
            2;
    lastFreshVideoTime =
        MySPUtil.get<int>("last_fresh_video_time_${userManager.user?.code}") ??
            0;
    state.todayIndex.value = DateTime.now().weekday - 1;
    _loadSignData();

    ///如果强制显示商品页，不显示直播了
    if (state.forceShowGoodsPage.value) {
      state.tabSelectIndex.value = 1;
      loadData();
      return;
    }
    Future.delayed(const Duration(seconds: 3), () {
      if (state.showLive.value) {
        hidLive();
      }
    });

    if (globalStoreData.offlineResult.value != null) {
      state.showLive.value = true;
      ssReportSSEEvent("ad_entrance_im",
          parameters: {"advertising_name": "离线奖励", "advertising_type": "激励"});
    }
    ssReportSSEEvent("phone_im", parameters: {
      "state":
          (globalStoreData.offlineResult.value != null) ? "离线奖励可领取" : "离线奖励不可领取"
    });
    int? index = MySPUtil.get<int>("mika_live_index");
    if (index == null) {
      index = Random().nextInt(liveCount);
      MySPUtil.set("mika_live_index", index);
    }
    state.lottieIndex.value = index;
    if (level == 0) {
      state.liveName.value =
          ["Mika吃播初尝试", "Mika诵经直播房", "Mika唱歌live舞台"][state.lottieIndex.value];
    } else if (level == 1) {
      state.liveName.value =
          ["Mika吃播大放送", "Mika禅意直播室", "Mika唢呐直播展示厅"][state.lottieIndex.value];
    } else if (level == 2) {
      state.liveName.value =
          ["Mika吃播抢先看", "Mika敲敲直播中", "Mika二胡直播鉴赏馆"][state.lottieIndex.value];
    } else {
      state.liveName.value =
          ["Mika沉浸式吃播", "Mika焚香直播中", "Mika舞蹈直播房"][state.lottieIndex.value];
    }
    requestMiCircle();
  }

  requestMiCircle() {
    Api.post((client) {
      return client.topMoment();
    }).then((result) {
      if (result != null) {
        state.topCircleData.value = result;
        globalStoreData.redPoint.hasNewMiCircleFinish.value =
            result.hasFinished ?? true;
        fillMiCircle();
      } else {
        globalStoreData.redPoint.hasNewMiCircleFinish.value = true;
      }
    }).catchError((e) {
      print("获取米圈信息失败:${e.toString()}");
    });
  }

  finishMiCircle(CircleItems? item, {bool fromHistory = false}) async {
    print("完成mi圈");
    ssReportSSEEvent("mi_over", parameters: {"name": item?.name});
    if (item == null || item.hasFinished == true) {
      return;
    }
    Api.post((client) {
      return client.finishMoment(item.id);
    }).then((result) {
      print("历史数据：${result}  ${fromHistory}");
      if (result != null) {
        if (!fromHistory) {
          state.topCircleData.value?.hasFinished = true;
          globalStoreData.redPoint.hasNewMiCircleFinish.value = true;
          state.topCircleData.refresh();
          saveMiCircle();
        } else {
          final changeItem =
              state.messageHistory.firstWhereOrNull((e) => e.id == item.id);
          print("历史数据：${changeItem}");
          if (changeItem != null) {
            changeItem.hasFinished = true;
            state.messageHistory.refresh();
            state.hasUnReadMiCircle.value = state.messageHistory
                    .firstWhereOrNull(
                        (element) => (element.hasFinished != true)) !=
                null;
          }
        }
      }
    }).catchError((e) {
      print("获取米圈信息失败:${e.toString()}");
    });
  }

  fillMiCircle() async {
    final miCircle = state.topCircleData.value;
    if (miCircle == null) {
      return;
    }
    final id = miCircle.id;
    final lastSelect =
        await getCacheData("mi_last_select_1", ignoreTime: true, (obj) {
      return SelectCache.fromJson(obj as Map<String, dynamic>);
    });
    state.chatMessages.clear();
    if (lastSelect?.selectList == null || lastSelect?.id != id) {
      state.currentUserItem.clear();
      return;
    }

    ///填充历史选择
    state.chatMessages
        .add(Items("mika", "", img: miCircle.img, children: miCircle.items));
    var deep = miCircle.items;

    ///倒序操作
    for (var i = lastSelect!.selectList!.length - 2; i >= 0; i--) {
      final item = lastSelect.selectList![i];
      final selectItem =
          deep?.firstWhereOrNull((e) => e.content == item.content);
      if (selectItem != null) {
        selectItem.isOpenEmotion = item.isOpenEmotion;
        state.chatMessages.insert(0, selectItem);
        final child = selectItem!.children;
        if (child?.isNotEmpty != true) {
          break;
        }
        deep = child!;
      } else {
        break;
      }
    }
  }

  saveMiCircle() {
    print("保存进度");
    saveCacheData(
        "mi_last_select_1",
        jsonEncode(SelectCache(
            state.topCircleData.value?.id ?? 0, state.chatMessages)),
        const Duration(days: 100));
  }

  hidLive() {
    state.liveAlpha.value = 0;
    Future.delayed(const Duration(milliseconds: 300), () {
      state.showLive.value = false;
    });
  }

  @override
  void dispose() {
    ///如果有鱼干奖励，用户不点领取，也要刷新鱼干
    confirmResult(auto: true);
    super.dispose();
  }

  SignInfo? signInfo;

  void _loadSignData() {
    Api.post((client) {
      return client.requestSignInfo();
    }).then((info) {
      signInfo = info;
      state.hasFull.value = info?.has_full ?? false;
      print("签名信息:${info?.days.toString()}");
      _handleResult();
    }).catchError((e) {
      print("签名信息:${e.toString()}");
    });
  }

  ///签到
  onSignClick() {
    Api.post((client) {
      return client.dailySign();
    }).then((info) {
      if (info != null) {
        _reportReward(info.awards);
        final days = signInfo?.days ?? [];
        days.add(state.todayIndex.value);
        signInfo?.days = days;
        _showRewardDialog(info);
        globalStoreData.redPoint.todayIsNotSign.value = false;
        ssReportSSEEvent("sign_in_suc", parameters: {
          "today_award": findSignRewardEvent(),
          "week_award": findFullRewardEvent()
        });
      }
    }).catchError((e) {});
  }

  var totalGold = 0;

  _showRewardDialog(SignResult result) {
    AudioPlayerUtil.play('audio/showReward/showReward.mp3');
    state.rewardBeySign.value = true;
    final reward = result.awards?.firstOrNull;
    if (reward != null) {
      state.rewardResult.value = reward;
    }
    totalGold = result?.fish ?? 0;
    final finiture =
        result.awards?.firstWhereOrNull((item) => (item.type == "furniture"));
    if (finiture != null) {
      userManager.loadMyFurniture();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FURNITURE);
    }
    if (result.awards.firstOrNull?.type == "fish") {
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_COUNT);
    }
  }

  ///领取离线奖励
  takeOfflineReward(bool needDouble) {
    if (fastClick()) {
      return;
    }
    final reward = globalStoreData.offlineResult.value?.award?.count ?? 0;
    if (reward < 1) {
      return;
    }

    ssReportSSEEvent("live_ck",
        parameters: {"name": needDouble ? "双倍结算" : "直接结算"});
    if (needDouble) {
      ssReportSSEEvent('ad_request_user',
          parameters: {'advertising_name': '离线奖励', 'advertising_type': '激励广告'});
      _showAdVideo(() {
        _realTakeOfflineReward(true);
        ssReportSSEEvent("ad_award_get",
            parameters: {"advertising_name": "离线奖励", "award": "小鱼干${reward}"});
      });
    } else {
      _realTakeOfflineReward(false);
    }
  }

  backPress() {
    if (forceInterceptBack == true) {
      return;
    }
    if (state.widgetStack.isNotEmpty == true) {
      state.widgetStack.removeLast();
      state.widgetStack.refresh();
      return;
    }
    if (state.rewardResult.value != null) {
      return;
    }
    if (state.showFishNotEnoughDialog.value) {
      state.showFishNotEnoughDialog.value = false;
      return;
    }
    if (state.detailFurniture.value != null) {
      state.detailFurniture.value = null;
      return;
    }

    if (state.showPatchDialog.value >= 0) {
      state.showPatchDialog.value = -1;
      return;
    }

    if (state.showLive.value) {
      hidLive();
      return;
    }
    if (state.tabSelectIndex.value != 0 && !state.forceShowGoodsPage.value) {
      state.tabSelectIndex.value = 0;
      return;
    }
    Get.back();
  }

  _realTakeOfflineReward(bool doubleTake) async {
    OfflineTakeResult? result;
    try {
      result = await Api.post((client) => client.offlineTake(doubleTake));
    } catch (e) {
      MyToastUtil.showFormalToast("领取失败${e.toString()}");
      print(e);
    }
    final reward = result?.awards?.firstOrNull;
    MySPUtil.set("mika_live_index", Random().nextInt(liveCount));
    if (reward != null) {
      AudioPlayerUtil.play('audio/showReward/showReward.mp3');
      final award = Awards(
        reward?.type ?? "fish",
        count: reward?.count ?? 10,
      );

      if (doubleTake) {
        ssReportSSEEvent("ad_award_get", parameters: {
          "advertising_name": "离线奖励",
          "award": "小鱼干${reward.count ?? 10}"
        });
      }

      globalStoreData.offlineResult.value = null;
      state.rewardResult.value = award;
      totalGold = result?.fish ?? 0;
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_COUNT);
    }
  }

  _showAdVideo(Function success) {
    if ((globalStoreData.mProperty.value?.adCoupon ?? 0) <= 0) {
      AdUtils.showAdWithExtra("离线奖励", (model) {
        success();
      }, (code, message) {
        if (code != AdUtil.RESULT_CODE_JUMP) {
          MyToastUtil.showFormalToast("广告加载失败");
        }
      });
      return;
    }
    putPage(PhoneFreshAdCouponDialog(
        showDialogBg: true,
        callback: (useCoupon) async {
          if (useCoupon) {
            backPress();
            success();
            ssReportSSEEvent('Ad_free_suc', parameters: {
              'advertising_name': '离线奖励',
              'number_remaining': '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
            });
          } else {
            AdUtils.showAdWithExtra("离线奖励", (model) {
              success();
            }, (code, message) {
              if (code != AdUtil.RESULT_CODE_JUMP) {
                MyToastUtil.showFormalToast("广告加载失败");
              }
            });
          }
        }));
  }

  _reportReward(List<Awards> awards) {
    final fishAward =
        awards?.firstWhereOrNull((item) => item.furniture == "fish");
    if (fishAward != null) {
      ssReportSSEEvent("resource_change", parameters: {
        "change_reason": "签到",
        "change_name": "小鱼干",
        "change_type": "获取",
        "change_number": fishAward.count,
      });
    }
    final list = [];
    for (var item in awards) {
      if (item.type != "furniture") {
        continue;
      }
      final reportJson = item.furniture?.getReportJson();
      if (reportJson != null) {
        list.add(reportJson);
      }
    }
    if (list.isNotEmpty) {
      ssReportSSEEvent("furniture_get", parameters: {
        "entrance": "签到",
        "furniture_list": list,
      });
    }
  }

  putPage(Widget widget) {
    print("添加页面");
    state.widgetStack.add(widget);
  }

  ///补签
  patchSign(int index) {
    if ((globalStoreData.mProperty.value?.adCoupon ?? 0) > 0) {
      putPage(PhoneFreshAdCouponDialog(callback: (useCoupon) async {
        backPress();
        if (useCoupon) {
          ssReportSSEEvent('Ad_free_suc', parameters: {
            'advertising_name': '周签到任务',
            'number_remaining': '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
          });
          _requestPatchSign(index);
        } else {
          final index = state.showPatchDialog.value;
          ssReportSSEEvent('ad_request_user', parameters: {
            'advertising_name': '周签到任务',
            'advertising_type': '激励广告'
          });
          AdUtils.showAdWithExtra('周签到任务', (model) {
            _requestPatchSign(index);
          }, (code, message) {
            if (code != AdUtil.RESULT_CODE_JUMP) {
              MyToastUtil.showFormalToast("广告加载失败");
            }
          });
        }
      }));
    }else{
      final index = state.showPatchDialog.value;
      ssReportSSEEvent('ad_request_user', parameters: {
        'advertising_name': '周签到任务',
        'advertising_type': '激励广告'
      });
      AdUtils.showAdWithExtra('周签到任务', (model) {
        _requestPatchSign(index);
      }, (code, message) {
        if (code != AdUtil.RESULT_CODE_JUMP) {
          MyToastUtil.showFormalToast("广告加载失败");
        }
      });
    }
  }

  void _requestPatchSign(int index) {
    Api.post((client) {
      return client.patchSign(index + 1);
    }).then((info) {
      if (info != null) {
        _reportReward(info.awards);
        final award = info.awards?.firstOrNull;
        if (award != null) {
          ssReportSSEEvent("ad_award_get", parameters: {
            "advertising_name": "补签",
            "award": (award.type == "fish")
                ? "小鱼干${award.count}"
                : award.furniture?.name ?? "",
          });
        }

        final days = signInfo?.days ?? [];
        days.add(index);
        signInfo?.days = days;
        _handleResult();
        _showRewardDialog(info);
        ssReportSSEEvent("sign_in_replenish_suc", parameters: {
          "replenish_award": findPassRewardEvent(index),
          "week_award": findFullRewardEvent()
        });
      }
    }).catchError((e) {});
    state.showPatchDialog.value = -1;
  }

  confirmResult({bool auto = false}) {
    final item = state.rewardResult.value;
    if (state.rewardResult.value == null) {
      return;
    }

    state.rewardResult.value = null;
    if (item?.type == "fish") {
      globalStoreData.fishCount.value = totalGold;
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_COUNT,
          extData: {"fishCount": totalGold});
    }
    _handleResult();
    refresh();
    if (state.rewardBeySign.value) {
      MyToastUtil.showFormalToast("签到成功辣");
    }
  }

  onFullClick() {
    if (state.hasFull.value) {
      MyToastUtil.showFormalToast("已领取过了哟");
      return;
    }
    if (state.signCount.value < 7) {
      MyToastUtil.showFormalToast("需要签到7天哟");
      return;
    }
    Api.post((client) {
      return client.fullSign();
    }).then((info) {
      if (info != null) {
        _reportReward(info.awards);
        signInfo?.has_full = true;
        state.hasFull.value = true;
        _showRewardDialog(info);
        ssReportSSEEvent("sign_in_suc", parameters: {
          "today_award": findSignRewardEvent(),
          "week_award": findFullRewardEvent()
        });
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("获取满签奖励失败${e.toString()}");
    });
  }

  void _handleResult() {
    if (signInfo == null) {
      return;
    }
    final days = signInfo!.days;

    if (days != null && days!.isNotEmpty) {
      ///遍历signInfo!.awards,如果index在days中包含，那么将里边的isSign 设置为true
      var index = 0;
      signInfo!.awards?.forEach((item) {
        item?.isSign = days.contains(index);
        index++;
      });
    }
    state.fullReward.value = signInfo?.full_award;
    state.rewardList.clear();
    if (signInfo!.awards != null) {
      state.rewardList.addAll(signInfo!.awards!);
    }
    state.signCount.value = days?.length ?? 0;
    globalStoreData.redPoint.todayIsNotSign.value =
        !(signInfo?.days?.contains(state.todayIndex.value) ?? false);
  }

  @override
  void onReady() {
    super.onReady();
    _subscription =
        globalStoreData.mUserInfoState.mAllFurniture.listen(myFurnitureChange);
  }

  myFurnitureChange(List<Furniture?> furnitures) {
    print("我的家具更新");
    _mergeList(allGoods, false);
  }

  /// 合并列表,将我已拥有的数量给列表数据
  _mergeList(List<Furniture> furnitures, bool needReport) {
    final myFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    if (furnitures.isBlank ?? true) {
      return;
    }
    if (myFurniture.isBlank ?? true) {
      _groupGoods(furnitures, needReport);
      return;
    }
    furnitures.forEach((item) {
      final findItem =
          myFurniture.firstWhereOrNull((myItem) => myItem!.id == item!.id);
      item!.count = findItem?.count ?? 0;
    });

    _groupGoods(furnitures, needReport);
  }

  _groupGoods(List<Furniture> furnitures, bool needReport) {
    print("家具刷新:${needReport}");
    state.phoneShopItems.value =
        furnitures.sublist(0, min(4, furnitures.length));
    final item = furnitures.elementAtOrNull(4);
    print("家具刷新:${item?.name}  ${item?.count}");
    state.detailFurnitureHard.value = item;
    state.detailFurnitureHard.refresh();
    ////0:地板  1：墙壁  4：邮箱 5：木台
    if (item?.type == "0") {
      state.hardFurnitureType.value = "地板";
    } else if (item?.type == "1") {
      state.hardFurnitureType.value = "墙壁";
    } else if (item?.type == "4") {
      state.hardFurnitureType.value = "邮箱";
    } else if (item?.type == "5") {
      state.hardFurnitureType.value = "木台";
    } else {
      state.hardFurnitureType.value = "";
    }
    state.phoneShopItems.refresh();
    if (needReport) {
      ssReportSSEEvent("furniture_im", parameters: {
        "furniture_list": findFurnitureListEvent(),
        "money_amount": globalStoreData.fishCount.value,
        "room_number_suc": userManager.user?.mika?.room ?? 0,
      });
    }
  }

  showDetail(Furniture elementAt) {
    state.detailFurniture.value = elementAt;
  }

  ///购买商品
  beyGoods(Furniture furniture, int count) async {
    final netData = await Api.post((client) {
      return client.beyGoods(furniture.id, count,
          discount: furniture.discount ?? 1);
    }).catchError((e) {
      print(e.toString());
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast("购买失败:${e.toString()}");
      }
    });
    final fish = netData?.fish;

    if (fish != null) {
      ssReportSSEEvent("resource_change", parameters: {
        "change_reason": "购买家具",
        "change_name": "小鱼干",
        "change_type": "消耗",
        "change_number": (furniture.fish ?? 0) * count,
      });
      ssReportSSEEvent("furniture_get", parameters: {
        "entrance": "宜家",
        "furniture_list": [furniture.getReportJson()],
      });
      AudioPlayerUtil.play('audio/showReward/showReward.mp3');
      state.rewardResult.value =
          Awards("furniture", count: count, furniture: furniture);
      state.rewardBeySign.value = false;
      userManager.modifyFish(fish);
      state.detailFurniture.value = null;
      userManager.loadMyFurniture();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FURNITURE);
      var newFurniture = state.phoneShopItems
          .firstWhereOrNull((element) => element.id == furniture.id);
      if (furniture.id == state.detailFurnitureHard.value?.id) {
        newFurniture = state.detailFurnitureHard.value;
      }
      newFurniture?.count = newFurniture.count + count;
      ssReportSSEEvent("furniture_buy_suc",
          parameters: findFurnitureEvent(newFurniture));
    }
  }

  var cacheTime = 0;

  loadData({bool forceFresh = false}) async {
    ssReportSSEEvent("phone_ck", parameters: {"name": "姨家百货"});
    cacheTime = 0;
    PhoneStoreData? cache;
    if (!forceFresh) {
      cache = await getCacheData<PhoneStoreData>("phone_store_data",
          (data) => PhoneStoreData.fromJson(data as Map<String, dynamic>));
      cacheTime = MySPUtil.get<int>(
              "store_goods_fresh_time_${userManager.user?.mika?.mika_no ?? ""}") ??
          0;
    }
    print("商店数据: ${forceFresh} ${cache}");
    if (cache == null) {
      final netData = await Api.post((client) {
        return client.requestPhoneStore();
      }).catchError((e) {
        print(e.toString());
      });
      if (netData != null) {
        //获取当前时间戳
        netData.time = DateTime.now().millisecondsSinceEpoch;
        saveCacheData(
            "phone_store_data", jsonEncode(netData), const Duration(hours: 1));
        cacheTime = DateTime.now().millisecondsSinceEpoch;
        MySPUtil.set(
            "store_goods_fresh_time_${userManager.user?.mika?.mika_no ?? ""}",
            cacheTime);
        cache = netData;
      }
    }
    if (cache?.items.isBlank ?? true) {
      return;
    }
    if ((DateTime.now().millisecondsSinceEpoch - cacheTime) <
        const Duration(hours: 1).inMilliseconds) {
      mTimer?.cancel();
      mTimer = null;
      mTimer = Timer.periodic(const Duration(seconds: 1), callback);
      callback(mTimer!);
    } else {
      loadData(forceFresh: true);
    }
    allGoods.clear();
    allGoods.addAll(cache!.items!);
    _mergeList(allGoods, true);
  }

  void callback(Timer timer) {
    final sur = 3600 -
        ((DateTime.now().millisecondsSinceEpoch - cacheTime) / 1000).toInt();
    if (sur <= 0 || sur > 3600) {
      timer.cancel();
      loadData(forceFresh: true);
      if (state.tabSelectIndex.value != 1) {
        globalStoreData.redPoint.hasNewFurniture.value = true;
      }
    }
    //将surplusTimeInSeconds格式化为00:00,要求分钟和秒都为两位数
    state.surplusTime.value =
        "${(sur ~/ 60).toString().padLeft(2, '0')} : ${(sur % 60).toString().padLeft(2, '0')}";
  }

  onSignPageSelected() {
    ssReportSSEEvent("phone_ck", parameters: {"name": "日历"});
    state.tabSelectIndex.value = 2;
    final list = state.rewardList.value;
    final todayIndex = state.todayIndex.value;
    for (Awards item in list) {
      final index = list.indexOf(item);
      if (index < todayIndex && !item.isSign) {
        ssReportSSEEvent("ad_entrance_im", parameters: {
          "advertising_name": "周签到任务",
          "advertising_type": "激励"
        });
        break;
      }
    }
  }

  var isStartingPoison = false.obs;

  startPoison() async {
    if (isStartingPoison.value) {
      return;
    }
    ssReportSSEEvent("phone_ck", parameters: {"name": "女巫的毒药"});
    isStartingPoison.value = true;
    try {
      final result =
          await Api.post((client) => client.getPoison()).catchError((e) {});
      final roomId = result?.roomId;
      if (result != null && roomId?.isNotEmpty == true) {
        Get.toNamed(Routes.witchPoison, parameters: {
          "roomId": roomId.toString(),
          "adminCode": result.code
        });
      }
    } catch (e) {
      print(e);
    } finally {
      Future.delayed(const Duration(milliseconds: 500), () {
        isStartingPoison.value = false;
      });
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    mTimer?.cancel();
    super.onClose();
  }

  String findFullRewardEvent() {
    final reward = state.fullReward.value;
    if (reward == null) {
      return "";
    }
    if (reward.type == "fish") {
      return "小鱼干${reward.count}";
    }
    final furniture = reward.furniture;
    return "${furniture?.name}${reward.count}";
  }

  String findSignRewardEvent() {
    final reward = state.rewardList.elementAtOrNull(state.todayIndex.value);
    if (reward == null) {
      return "";
    }
    if (reward.type == "fish") {
      return "小鱼干${reward.count}";
    }
    final furniture = reward.furniture;
    return "${furniture?.name}${reward.count}";
  }

  String findPassRewardEvent(int index) {
    final reward = state.rewardList.elementAtOrNull(index);
    if (reward == null) {
      return "";
    }
    if (reward.type == "fish") {
      return "小鱼干${reward.count}";
    }
    final furniture = reward.furniture;
    return "${furniture?.name}${reward.count}";
  }

  Map<String, dynamic> findFurnitureEvent(Furniture? furniture) {
    return {
      "first_type": furniture?.cate?.parentCateName,
      "second_type": furniture?.cate?.name,
      "name": furniture?.name,
      "is_owner": (furniture?.count ?? 0) > 0,
      "owner_num": furniture?.count ?? 0,
      "price": furniture?.fish,
      "money_amount": globalStoreData.fishCount.value,
      "room_number_suc": userManager.user?.mika?.room ?? 0,
    };
  }

  List<Map<String, dynamic>> findFurnitureListEvent() {
    List<Map<String, dynamic>> list = [];
    for (var item in state.phoneShopItems) {
      list.add({
        "first_type": item.cate?.parentCateName,
        "second_type": item.cate?.name,
        "name": item.name,
        "is_owner": item.count > 0,
        "owner_num": item.count,
        "price": item.fish,
      });
    }
    final furniture = state.detailFurnitureHard.value;
    if (furniture != null) {
      list.add({
        "first_type": furniture.cate?.parentCateName,
        "second_type": furniture.cate?.name,
        "name": furniture.name,
        "is_owner": furniture.count > 0,
        "owner_num": furniture.count,
        "price": furniture.fish,
      });
    }
    return list;
  }
}
