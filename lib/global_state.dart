import 'package:get/get.dart';
import 'package:mika/bean/day_task_bean.dart';
import 'package:mika/bean/offline_time_result.dart';
import 'package:mika/bean/package_result.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/user/red_point.dart';
import 'package:mika/view/main/user_state.dart';

import 'bean/blueprint_bean.dart';
import 'bean/current_activity_bean.dart';
import 'bean/global_config.dart';
import 'bean/mutual_mika_bean.dart';
import 'bean/regard_activitie_bean.dart';

/// 全局状态管理,对于很多数据，比如用户数据，首页红点状态，都可以采用全局管理的数据
class GlobalState {
  ///鱼干数量
  var fishCount = 0.obs;
  ///我的资产信息
  var mProperty = Rx<SpendFishBean?>(null);
  ///背包数据
  var mPackageData = RxList<PackageItem>();
  ///首页红点管理
  final RedPointState redPoint = RedPointState();

  ///任务列表
  RxList<ToDayTask> toDayTaskList = <ToDayTask>[].obs;

  ///已领取任务id
  RxList<int> toDayTaskIdList = <int>[].obs;

  ///今日使用时长。
  int todayUseSeconds = 0;

  ///未读足迹数量
  var unreadFootstepNum = 0.obs;

  ///未读故事数量
  var unreadTalesNum = 0.obs;

  ///离线收益
  var offlineResult = Rx<OfflineTimeResult?>(null);

  ///全局配置
  var globalConfig = Rx<GlobalConfig?>(null);

  ///双方Mika信息
  var mutualMikaBean = Rx<MutualMikaBean?>(null);
  ///自己爱称
  var myNickName = '-'.obs;
  ///对方爱称
  var otherNickName = '-'.obs;
  ///对Mika的称呼
  var mikaNickName = '-'.obs;

  ///总体未读消息数量（以前只有你演我猜，所以就用了这一个）
  var performUnreadNum = 0.obs;

  ///你说我猜未读消息数量
  var sayAndGuessUnreadNum = 0.obs;

  ///你演我猜未读消息数量
  var newPerformUnreadNum = 0.obs;

  ///互动提醒下下标
  var showRemindIndex = 0.obs;

  ///对方是否在你演我猜界面
  var otherIsOnLine = false.obs;

  ///对方是否在你说我猜界面
  var otherIsOnSayAndGuess = false.obs;
  ///替换映射关系
  var formatMap = <String, String>{};

  ///用户信息
  var mUserInfoState = UserInfoState();

  ///节日信息
  var festival = ''.obs;

  /// 是否有未领取奖励的图鉴
  var hasUnReceiveBlueprint = false.obs;

  /// 钻石抽奖是否结束
  var isChildWheelSpinning = false.obs;

}
