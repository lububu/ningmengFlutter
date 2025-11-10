import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/red_point.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/main/scene_helper.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../bean/baby_task_bean.dart';
import '../core/utils/my_sp_util.dart';
import '../core/utils/my_toast_util.dart';
import '../route/Routes.dart';

//用户管理，全局只需要初始化一个
//获取方式使用Getx， final UserManager userCenter = Get.find<UserManager>();
class UserManager extends GetxController {
  final Rx<UserBean?> rxUser = globalStoreData.mUserInfoState.rxUser;
  final state = globalStoreData.mUserInfoState;
  final mSceneHelper = SceneHelper();

  UserBean? get user => rxUser.value;

  ///我的用户额外信息
  var myExtraData = RxMap<String, dynamic>();

  ///闺蜜用户额外信息
  var otherExtraData = RxMap<String, dynamic>();

  ///任务完成情况
  var todayTaskCache = RxMap<String, int>();

  var blackOther = false.obs;
  StreamSubscription? _goldListen;

  @override
  void onInit() {
    super.onInit();
    //有限读取缓存数据填充
    var userMap = MySPUtil.getJson("user");
    if (null != userMap) {
      rxUser.value = UserBean.fromJson(userMap);
    }
    loadExtraData();
    _goldListen = globalStoreData.fishCount.listen((v) {
      ssUserSet({"user_fish": v});
    });

    loadFishCountCache();
  }

  @override
  void dispose() {
    _goldListen?.cancel();
    super.dispose();
  }

  void setUser(UserBean? user) {
    rxUser.value = user;
    globalStoreData.mikaNickName.value = user?.mika?.name ?? "-";
    MySPUtil.setJson("user", user);
    App.initRongYun();
    rxUser.refresh();
    if (_canLoadDecoration()) {
      mSceneHelper.setMikaNum(user?.mika?.mika_no ?? "", user?.mika?.room ?? 1);
    }
    if (user == null) {
      return;
    }
    var grade = "";
    if (user?.lestBoy() == true) {
      grade = user?.getLevelWord() ?? "";
    } else if (user?.inBaby() == true) {
      grade = "婴儿期";
    } else if (user?.inHatch() == true) {
      grade = "破壳期";
    } else if (user?.inSign() == true) {
      grade = "匹配未签约";
    } else {
      grade = "未匹配";
    }
    ssUserSet({
      "user_mate": user?.mika?.mika_no?.isNotEmpty == true,
      "user_cont": (user?.inBind() || user?.inSign()) ? false : true,
      "user_role": (user?.mika?.inviter == true) ? "咪" : "龟",
      "user_grade": grade,
      "user_room": user?.mika?.room ?? 1,
      "user_grade1": grade,
    });
    ssSuperProperties({
      "user_grade1": grade,
    });
  }

  /// 获取Mika升级奖励配置
  requestMikaLevelUpConfigs() {
    Api.post((client) {
      return client.levelUpConfigs();
    }).then((result) async {
      state.levelUpBean = result;
    }).catchError((e) {
      print("获取Mika升级奖励配置失败:${e.toString()}");
    });
  }

  randomName() {
    final na = "bbb:${Random.secure().nextInt(100)}";
    rxUser.value?.name = na;
    rxUser.refresh();
  }

  bool needLevelUp() {
    return user?.needLevelUp(state.levelUpBean) == true;
  }

  modifyUserInfo({String? name, int? fish, int? yoke, int? autoDestroyTime}) {
    if (user == null) {
      return;
    }
    if (name != null) {
      user?.name = name!;
    }
    if (fish != null) {
      globalStoreData.fishCount.value = fish!;
    }
    if (yoke != null) {
      user?.mika?.yoke = yoke;
    }
    if (autoDestroyTime != null) {
      user?.mika?.auto_destroy_time = autoDestroyTime;
      ssUserSet({"user_burn": autoDestroyTime > 0});
    }
    setUser(user);
  }

  modifyFish(int fish) {
    globalStoreData.fishCount.value = fish;
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_STORE);
  }

  ///修改资产数量
  modifyProperty({int? fish, int? adCoupon, int? stones}) {
    if (fish != null) {
      globalStoreData.fishCount.value = fish;
    }
    if (adCoupon != null) {
      globalStoreData.mProperty.value?.adCoupon = adCoupon;
    }
    if (stones != null) {
      globalStoreData.mProperty.value?.stones = stones;
    }
    globalStoreData.mProperty.refresh();
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_STORE);
  }

  modifyStone(int stones) {
    globalStoreData.mProperty.value?.stones = stones;
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
  }

  bool isLogin() {
    return user?.code?.isNotEmpty == true;
  }

  void logOut() {
    MySPUtil.set("is_music_bg", true);
    MySPUtil.set("is_music_sound", true);
    MySPUtil.remove("groupId");
    MySPUtil.remove("questionsList");
    MySPUtil.remove("originalQuestionsList");
    MySPUtil.remove("PictureDetail");
    MySPUtil.remove("myFestivals");
    globalStoreData.festival.value = '';
    globalStoreData.mProperty.value = null;
    ssUserSet({"user_vip": false});
    setUser(null);

    Get.offAllNamed(Routes.login);
    App.engine?.disconnect(false);
  }

  ///调用接口更新本地user信息
  Future<bool> updateUserinfo() async {
    if (!isLogin()) {
      return false;
    }
    try {
      final result = await Api.post((client) async {
        return client.updateUserinfoForTest();
      });
      if (result != null) {
        setUser(result);
        if (!result.inBind()) {
          loadFormatMap(first: true);
        }
      }

      return result != null;
    } catch (e) {
      print(e);
      ssReportSSEEvent("update_user_info_fail",
          parameters: {"data": e.toString()});
      return false;
    }
  }

  ///获取我的家具数据
  loadMyFurniture() {
    mSceneHelper.freshMyFurniture();
  }

  loadTask() {
    final cacheKey =
        "task_finish${user?.code ?? ""}_${user?.mika?.mika_no ?? ""}";
    final taskCache = MySPUtil.getJson(cacheKey);
    DayFinishCache? dayFinishCache;

    ///格式化当前日期
    final day = DateTime.now();
    final formatDay = "${day.year}-${day.month}-${day.day}";
    if (taskCache != null) {
      final cache = DayFinishCache.fromJson(taskCache);
      if (cache.date == formatDay) {
        dayFinishCache = cache;
      }
    }
    todayTaskCache.clear();
    if (dayFinishCache?.finishMap != null) {
      todayTaskCache.addAll(dayFinishCache!.finishMap!);
    }
    todayTaskCache.refresh();
  }

  ///获取我的鱼干（资产）数据
  loadFishCount() {
    if (user?.mika == null) {
      globalStoreData.fishCount.value = 0;
      globalStoreData.mProperty.value = null;
      ssUserSet({"user_vip": false});
      ssSuperProperties({"user_vip": false});
      return;
    }

    final userProperty =
        MySPUtil.getJson("user_property_${user?.mika?.mika_no}");
    if (userProperty?.isNotEmpty == true) {
      final result = SpendFishBean.fromJson(userProperty!);
      globalStoreData.fishCount.value = result?.fish ?? 0;
      globalStoreData.mProperty.value = result;
    }
    Api.post((client) {
      return client.getFish();
    }).then((result) {
      if (result != null) {
        globalStoreData.fishCount.value = result?.fish ?? 0;
        globalStoreData.mProperty.value = result;
        MySPUtil.set(
            "user_property_${user?.mika?.mika_no}", jsonEncode(result));
        ssUserSet(
            {"user_vip": globalStoreData.mProperty.value?.isVip() == true});
        ssSuperProperties(
            {"user_vip": globalStoreData.mProperty.value?.isVip() == true});
      }
    }).catchError((e) {});
  }

  loadFishCountCache() {
    if (user?.mika == null) {
      globalStoreData.fishCount.value = 0;
      globalStoreData.mProperty.value = null;
      ssUserSet({"user_vip": false});
      ssSuperProperties({"user_vip": false});
      return;
    }

    final userProperty =
        MySPUtil.getJson("user_property_${user?.mika?.mika_no}");
    if (userProperty?.isNotEmpty == true) {
      final result = SpendFishBean.fromJson(userProperty!);
      globalStoreData.fishCount.value = result?.fish ?? 0;
      globalStoreData.mProperty.value = result;
    }
  }

  ///获取我的背包数据
  loadPackageData() {
    Api.post((client) {
      return client.listBackpack();
    }).then((result) {
      print("获取背包数据:${result.toString()}  ${result?.items.toString()}");
      globalStoreData.mPackageData.clear();
      if (result != null && result.items != null) {
        globalStoreData.mPackageData.addAll(result.items!);
      }
    }).catchError((e) {
      print("获取背包数据出错");
    });
  }

  ///保存我的额外数据
  saveMyExtraData() async {
    if (user?.mika == null) {
      return;
    }
    final result =
        await Api.postWithBase((client) => client.saveExtData(myExtraData));
    if (result?.code == 200) {
      MySPUtil.setJson("myExtraData", myExtraData.value);
    }
    return result?.code == 200;
  }

  loadExtraData() {
    myExtraData.value = MySPUtil.getJson("myExtraData") ?? HashMap();
    otherExtraData.value = MySPUtil.getJson("otherExtraData") ?? HashMap();
  }

  ///保存我的额外数据
  Future<bool> loadMyExtraData() async {
    if (user?.mika == null) {
      return false;
    }
    print("获取我的额外数据");
    final result = await Api.postWithBase((client) => client.getMyExtData());
    if (result?.code == 200) {
      final data = result?.data?.data ?? {};
      myExtraData.value = data;
      MySPUtil.setJson("myExtraData", myExtraData.value);
    }
    if (result?.code == 400) {
      myExtraData.value.clear();
      MySPUtil.setJson("myExtraData", myExtraData.value);
    }
    return result?.code == 200;
  }

  ///获取闺蜜的额外数据
  Future<bool> loadOtherExtraData() async {
    if (user?.mika == null) {
      return false;
    }
    print("获取闺蜜的额外数据");
    final result = await Api.postWithBase((client) => client.getOtherExtData());
    if (result?.code == 200) {
      final data = result?.data?.data ?? {};
      otherExtraData.value = data;
      MySPUtil.setJson("otherExtraData", otherExtraData.value);
    }
    if (result?.code == 400) {
      otherExtraData.value.clear();
      MySPUtil.setJson("otherExtraData", otherExtraData.value);
    }

    return result?.code == 200;
  }

  reportUserInfo() {
    ssUserSet({"user_occasion": user?.constellation ?? ""});
    ssUserSet({"user_gender": user?.gender ?? ""});
    ssUserSet({"user_age": user?.birthday ?? "2008-01-01"});

    ///修改了用户信息
    loadFormatMap(first: false);
  }

  loadFormatMap({bool first = true}) {
    if (first && globalStoreData.formatMap.isEmpty) {
      ///先添加几个默认的，防止请求失败了无法替换
      final isHuman = (Get.find<UserManager>().user?.gender ?? "女") == "女";
      final otherisHuman =
          (Get.find<UserManager>().user?.other_user?.gender ?? "女") == "女";
      globalStoreData.formatMap["{user_name}"] = isHuman ? "妈咪" : "爸比";
      globalStoreData.formatMap["{other_name}"] = "ta";
      if (isHuman && otherisHuman) {
        globalStoreData.formatMap["{together_name}"] = "妈咪们";
      } else if (!isHuman && !otherisHuman) {
        globalStoreData.formatMap["{together_name}"] = "爸比们";
      } else {
        globalStoreData.formatMap["{together_name}"] = "爸比妈咪们";
      }
    }
    Api.post((client) {
      return client.getFormatCallName();
    }).then((v) {
      if (v?.items != null && v?.items?.isNotEmpty == true) {
        globalStoreData.formatMap.addAll(v!.items!);
      }
    }).catchError((e) {});
  }

  _canLoadDecoration() {
    return (user?.fullLevel ?? -1) >= 0;
  }

  syncAllData({updateUserInfo = false}) async {
    if (updateUserInfo) {
      await updateUserinfo();
      if (_canLoadDecoration()) {
        mSceneHelper.setMikaNum(
            user?.mika?.mika_no ?? "", user?.mika?.room ?? 1);
      }
    }
    MySPUtil.remove("PictureDetail");
    loadFishCount();
    loadPackageData();
    loadMyExtraData();
    loadOtherExtraData();
    checkBlackOther();
    loadTask();
    doHttpGetListUserMika();
    reportEvent("startUp");
  }
}

reportEvent(String event) {
  final user = Get.find<UserManager>().user;
  if (user?.mika == null) {
    return;
  }
  final key = "start_report_time_${user?.mika?.mika_no}_${event}";
  final lastStartReport = MySPUtil.get<int>(key) ?? 0;
  if (!DateTime.fromMillisecondsSinceEpoch(lastStartReport).isToday()) {
    Api.postWithBase((client) => client.occur(event)).then((v) {
      if (v?.code == 200) {
        MySPUtil.set(key, DateTime.now().millisecondsSinceEpoch);
      }
    });
  }
}

///用户红点相关的扩展
extension UserManagerExt on UserManager {
  ///获取红点数据
  loadRedPointData() async {
    if (user?.inBind() == true) {
      return;
    }
    print("是否有新的问答和点滴、信件");
    final result = await Api.postWithBase((client) => client.getRedHot())
        .catchError((e) {});
    if (result?.code == 200) {
      RedPointState rep = globalStoreData.redPoint;

      rep.hasNewMail.value = result?.data?.new_message ?? false;
      rep.hasNewLetter.value = result?.data?.new_letter ?? false;
      rep.hasNewQuestion.value = result?.data?.new_question ?? false;

      rep.hasNewFishPack.value = result?.data?.new_fish_pack ?? false;
      rep.hasNewStonePack.value = result?.data?.new_stone_pack ?? false;
      rep.hasNewCouponPack.value = result?.data?.new_coupon_pack ?? false;
      rep.hasNewLottery.value = result?.data?.new_lottery ?? false;
      rep.hasNewVipPack.value = result?.data?.new_vip_pack ?? false;

      rep.hasNewPackMessage.value = result?.data?.new_pack_message ?? false;
    }
    try {
      // 是否有新故事和足迹
      final resultTales = await Api.post((client) => client.newMikaTales());
      final resultFootSteps = await Api.post((client) => client.newFootsteps());

      globalStoreData.unreadFootstepNum.value =
          resultFootSteps?.items?.length ?? 0;
      globalStoreData.unreadTalesNum.value = resultTales?.items?.length ?? 0;
    } catch (e) {
      print(e);
    }
  }

  ///隐藏分类消息
  /*hideTypeMessage(String type) async {
    print("隐藏分类消息");
    if (globalStoreData.redPoint.newMessageTypes.contains(type) == false) {
      return;
    }
    final result =
        await Api.postWithBase((client) => client.hideTypeMessage(type));
    if (result?.code == 200) {
      //更新一下分类的
      loadRedPointData();
    }
  }*/

  checkBlackOther() {
    final otherCode = user?.other_user?.code;
    if (otherCode?.isNotEmpty != true) {
      return;
    }
    App.engine?.getBlacklistStatus(otherCode!,
        callback: IRCIMIWGetBlacklistStatusCallback(
            onSuccess: (a) {
              blackOther.value = (a == RCIMIWBlacklistStatus.inBlacklist);
            },
            onError: (a) => {}));
  }

  ///计算足迹和故事未读红点数量
  calculateUnRedStoryAndFootstepNum(String type) {
    switch (type) {
      case "footstep":
        globalStoreData.unreadFootstepNum.value -= 1;
        break;
      case "tales":
        globalStoreData.unreadTalesNum.value -= 1;
        break;
    }
  }

  ///获取双方Mika信息
  doHttpGetListUserMika() {
    if (user?.inBind() ?? true) {
      return;
    }
    Api.post((client) {
      return client.listUserMika();
    }).then((result) async {
      globalStoreData.mutualMikaBean.value = result;
      if (globalStoreData.mutualMikaBean.value != null) {
        globalStoreData.mutualMikaBean.value?.items?.forEach((item) {
          if (item.userCode == user?.code) {
            globalStoreData.myNickName.value = item.name ?? "-";
          } else {
            globalStoreData.otherNickName.value = item.name ?? "-";
          }
        });
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
