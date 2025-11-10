import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/bean/new_interaction.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/room.dart';

import '../../../bean/current_activity_bean.dart';
import '../../../bean/lllustrated_bean.dart';
import '../../../bean/mika_festivals_bean.dart';
import '../../../bean/regard_activitie_bean.dart';
import '../../../bean/sign_contract_result.dart';


class MainPageState {
  MainPageState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;
  var screenHeight = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  var yokeProgress = 0.0.obs;
  //是否在编辑模式
  var inEdit = false.obs;

  var storeExpand = true.obs;

  //仓库选中分类
  var storeSelectCate = 0.obs;

  //仓库筛选类型
  var storeSelectType = 0.obs;

  //家具分类数据
  var parentCatList = RxList<ParentCates>();

  //家具子分类数据
  var catList = RxList<Cates>();

  //选中的大分类id
  var selectParentCatID = 0.obs;

  //选中的子分类
  var selectCatID = 0.obs;

  //选中拥有的家具
  var furniture = RxList<Furniture>();

  //正在拖动中的家具
  Rx<Furniture?> inEditFurniture = Rx<Furniture?>(null);
  Rx<Furniture?> inReplaceFurniture = Rx<Furniture?>(null);

  var editGlobalPosition = Rx<Point?>(null);
  var canSave = true.obs;

  var totalPage = 0.obs;
  var currentPage = 0.obs;

  // 是否绑定过
  var hasBind = false.obs;

  // 是否已签约到过
  var hasSigned = false.obs;

  var signStartTime = 0.obs;
  var signFailTime = 0.obs;
  var meIsSign = true.obs;
  var otherIsSign = true.obs;
  var surplusTime = "".obs;
  var surplusSignTime = 0.0.obs;
  var mikaHead = "".obs;

  var canShowLockRoom = true.obs;

  var mikaAssets = "".obs;
  var currentDefaultAssets = "".obs;
  var levelUpAnimation = false.obs;
  ///展示切换互动动画
  var showInteractionChangeLottie = false.obs;

  ///mika互动数据
  var interactionBean = Rx<NewInteraction?>(null);

  /// 节日数据
  var mikaFestivalsBean = Rx<MikaFestivalsBean?>(null);
  /// 节日当前显示下标
  var festivalIndex = 0.obs;
  /// 节日当前名称
  var festivalName = "".obs;
  /// 节日当前图片
  var festivalImage = "".obs;
  /// 本地节日指示器
  var indicators = <Widget>[].obs;
  /// 节日轮播定时器
  Timer? festivalTimer;

  var interactionWord = "".obs;
  var showInteraction = false.obs;
  var requestInteraction = false.obs;
  var interactionChild = RxList<Children>();

  var showUnlockRoomAnimation = false.obs;

  /// 所有图鉴数据
  var allIllustratedList = RxList<LllustratedItem>();
  ///是否展开右边的工具条
  var expandRightTools = false.obs;

  /// 心意倒计时
  var countdownText = "".obs;

  /// 主题周赛pageview控制器
  var competitionPageController = PageController(viewportFraction: 1);

  /// 心意数据
  var regardActivitieList = <RegardActivitieItem>[].obs;
  /// 心意倒计时时间戳
  var regardActivitieCountdown = 0.obs;

  /// 主题周赛当前下标
  var competitionIndex = 0.obs;
  /// 主题周赛数据
  var competitionList = <CurrentActivityItem>[].obs;
}

