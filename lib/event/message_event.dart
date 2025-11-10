import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../bean/sign_contract_result.dart';

class FreshEvent {
  final RCIMIWMessage message;
  int? action = 0;

  FreshEvent(this.message, {this.action = 0});
}

/// 奖励完成事件
class AwardFinishEvent {
  final Awards? awards;

  AwardFinishEvent(this.awards);
}

///消息已读状态改变
class MessageReadChangeEvent {
  String? targetId;
  String? channelId;
  int? timestamp;

  MessageReadChangeEvent({this.targetId, this.channelId, this.timestamp});
}

///群消息已读状态改变
class GroupMessageReadChangeEvent {
  String? targetId;
  String? messageUId;
  Map? respondUserIds;

  GroupMessageReadChangeEvent(
      {this.targetId, this.messageUId, this.respondUserIds});
}

class OtherInActAndGuessPage {

  OtherInActAndGuessPage();
}

class OtherInSayAndGuessPage {

  OtherInSayAndGuessPage();
}

