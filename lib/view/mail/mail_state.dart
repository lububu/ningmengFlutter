import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../bean/interaction_message_bean.dart';
import '../../bean/official_message_bean.dart';
import '../../bean/page_pack_messages_bean.dart';

class MailState {
  MailState() {
    ///Initialize variables
    animatedListKey = GlobalKey<AnimatedListState>();
  }

  final EasyRefreshController easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  final EasyRefreshController easyGiftRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  final PageController pageController = PageController(initialPage: 0);

  final isDataReady = false.obs;

  // 底部提示
  final random = Random();

  var bomTip = "".obs;

  // tab下标
  var tabIndex = 3.obs;

  // 互动消息
  var interactionMessageList = <InteractionMessageItem>[].obs;

  // 官方消息
  var officialMessageList = <OfficialMessageItem>[].obs;

  // 礼物消息
  var giftMessageList = <PagePackMessagesItem>[].obs;

  // 官方消息是否有未读
  var isNotRead = false.obs;

  // 分页相关
  var page = 1.obs;
  var size = 6.obs;

  // 互动消息接口是否请求完成
  var isInteractionHttp = false.obs;
  // 官方消息接口是否请求完成
  var isOfficialHttp = false.obs;
  // 礼物消息接口是否请求完成
  var isGiftlHttp = false.obs;

  // 添加新项插入动画控制
  var insertAnimationDuration = const Duration(milliseconds: 300);
  // AnimatedList需要的GlobalKey
  late GlobalKey<AnimatedListState> animatedListKey;
  // 添加刷新标志
  var isRefreshing = false.obs;

  // 礼物分页相关
  var giftPage = 1.obs;
  var giftSize = 6.obs;
}
