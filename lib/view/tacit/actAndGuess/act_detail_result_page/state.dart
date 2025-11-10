import 'package:get/get.dart';
import 'package:mika/bean/act_answer_detail_result.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

class ActDetailResultPageState {
  var statusBarHeight = 0.0.obs;

  var questionId = 0.obs;

  var score = 0.obs;

  var answer = RxList<String>();
  var question = "".obs;

  var isActor = true.obs;
  //出题方姓名
  var actorName = "".obs;
  //答题方姓名
  var guesserName = "".obs;

  var dataString = "".obs;

  var noHistoryForSelf = false.obs;


  //聊天消息列表
  final RxList<RCIMIWMessage> messages = <RCIMIWMessage>[].obs;
}
