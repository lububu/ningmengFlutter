import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../bean/tacit_audio_bean.dart';

class SayAndGuessState {


  var statusBarHeight = 0.0.obs;
  ///题目的id同时也是聊天群的id
  var targetId = 0.obs;
  var roomId = "".obs;
  ///详情数据
  Rx<TacitAudioItem?> detailData =  Rx<TacitAudioItem?>(null);
  ///是否是演员
  var isActor = false.obs;
  ///剩余回答的次数
  var remainCount = 0.obs;
  var toolBarAlpha = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  //控制emoji列表展示
  var showEmojiPicker = false.obs;
  //是否还有历史记录
  var noHistory = false.obs;
  //是否还有自己服务器的历史记录
  var noHistoryForSelf = false.obs;
  //是否加载自己的聊天记录
  var onLoadSelf = false.obs;
  //发送按钮是否可发送
  var canSend = false.obs;
  //聊天消息列表
  final RxList<RCIMIWMessage> messages = <RCIMIWMessage>[].obs;
  //emoji列表
  final RxList<Map> emojis = <Map>[].obs;
  //是否已请求过消息
  var isLoaded = false.obs;

  var hasNotificationPermission = false.obs;

  var canShowNotificationPermission = true.obs;
  ///是否显示录音
  var showAudioRecord = false.obs;
  ///输入方式是否为键盘
  var inputTypeKeyboard = true.obs;

  var myAudioPlaying = false.obs;

  var videoIsPlay = false.obs;

  var videoCoverImg = "".obs;
  var videoPlayerController = Rx<VlcPlayerController?>(null);
}
