import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/contact/data/message_wrapper.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

class ContactState {
  ContactState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;

  var toolBarAlpha = 0.0.obs;
  var bottomNaviHeight = 0.0.obs;
  //控制emoji列表展示
  var showEmojiPicker = false.obs;
  //是否还有历史记录
  var noHistory = false.obs;
  //发送按钮是否可发送
  var canSend = false.obs;
  //聊天消息列表
  final RxList<MessageGroup> messageGroups = <MessageGroup>[].obs;
  //消息分组
  final HashMap<String, MessageGroup> messageGroupMap = HashMap<String, MessageGroup>();
  ///引用消息
  Rx<RCIMIWMessage?> quoteMessage = Rx<RCIMIWMessage?>(null);
  var quoteMessageText = "".obs;
  var todayString = "".obs;
  var emptyWord = "".obs;
  //emoji列表
  final RxList<Map> emojis = <Map>[].obs;
  //是否已请求过消息
  var isLoaded = false.obs;

  // 接收外部传进来的消息
  var receiveMsg = "".obs;


  var hasNotificationPermission = false.obs;

  var canShowNotificationPermission = false.obs;
  ///是否显示录音
  var showAudioRecord = false.obs;
  ///输入方式是否为键盘
  var inputTypeKeyboard = true.obs;

  var audioPlayMessageId = "".obs;

  var autoDestroyMessage = false.obs;

  var unReadCount = 0.obs;
  var showUnReadCount = false.obs;
}
