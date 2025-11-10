import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

class SayAndGuessDetailResultPageState {
  var statusBarHeight = 0.0.obs;

  var questionId = 0.obs;

  ///群id
  var groupId = "".obs;
  var score = 0.obs;

  var answer = RxList<String>();

  var resultSImg = "".obs;

  var questionVideo = "".obs;

  var question = "".obs;

  var isActor = true.obs;

  //出题方姓名
  var actorName = "".obs;
  var actorHead = "".obs;

  //答题方姓名
  var guesserName = "".obs;

  var dataString = "".obs;

  var noHistoryForSelf = false.obs;

  //聊天消息列表
  final RxList<RCIMIWMessage> messages = <RCIMIWMessage>[].obs;

  var videoIsPlay = false.obs;

  var videoPlayerController = Rx<VlcPlayerController?>(null);
}
