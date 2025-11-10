import 'dart:math';

import 'package:get/get.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

class WitchPoisonState {
  WitchPoisonState() ;

  var statusBarHeight = 0.0.obs;

  var roomId = "";

  var otherIsJoin = false.obs;
  var meIsJoin = false.obs;

  ///游戏进度0：未开始  1：选择毒药中，2：开始中 3:已结束
  var gameStep = 0.obs;
  var word1 = "女巫请睁眼".obs;
  var word1Bg = "poison_status_word_bg1.webp".obs;
  var word2 = "请选择你的毒药".obs;

  ///房主code
  var roomAdminCode = "".obs;
  var myCode = "".obs;
  var otherCode = "".obs;


  ///我选择的毒药
  var meSelectPoison = (-1).obs;
  ///对方选择的毒药
  var otherSelectPoison = (-1).obs;

  ///食物选择序列
  var foodSelectOrder = RxList<String>();
  var foodSelectIndex = RxList<int>();

  ///是否我的轮次
  var currentTurnCode = "".obs;

  var wordIndex = 0.obs;
  var word = "".obs;

  var showEmojiPicker = false.obs;

  var animationIndex = (-1).obs;

  //发送按钮是否可发送
  var canSend = false.obs;

  //聊天消息列表
  final RxList<RCIMIWMessage> messages = RxList<RCIMIWMessage>();

  //emoji列表
  final RxList<Map> emojis = <Map>[].obs;

  var audioPlayMessageId = "".obs;

  ///是否显示录音
  var showAudioRecord = false.obs;

  ///输入方式是否为键盘
  var inputTypeKeyboard = true.obs;

  var eyeAnimation = "assets/lottie/poison_eye_close/data.json".obs;
  var eyeRepeat = false.obs;

  var foodImages = RxList<String>([]);
}
