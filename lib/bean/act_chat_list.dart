import 'package:json_annotation/json_annotation.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../app.dart';
import '../view/contact/data/chat_items/message_type.dart';

part 'act_chat_list.g.dart';

@JsonSerializable()
class ActChatList extends Object {
  @JsonKey(name: 'items')
  List<Items> items;

  ActChatList(
    this.items,
  );

  factory ActChatList.fromJson(Map<String, dynamic> srcJson) =>
      _$ActChatListFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActChatListToJson(this);
}

@JsonSerializable()
class Items extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'perform_item_id')
  int performItemId;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'context')
  String? context;

  @JsonKey(name: 'message_id')
  String? message_id;

  @JsonKey(name: 'create_time')
  String? createTime;
  @JsonKey(name: 'time_stamp')
  int? timeStamp;

  Items(this.id, this.performItemId, this.userCode, this.type, this.context,
      {this.message_id, this.createTime, this.timeStamp});

  factory Items.fromJson(Map<String, dynamic> srcJson) =>
      _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

  ///转换到融云消息类型
  Future<RCIMIWCustomMessage?> toRongMessage(
      String targetCode, String myCode) async {
    if (type != "RC:TxtMsg" &&
        type != "RC:ImgMsg" &&
        type != "RC:IWNormalMsg" &&
        type != "RC:HQVCMsg") {
      return null;
    }
    final customData = {};
    customData["type"] = type;
    customData["context"] = context;
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
      RCIMIWConversationType.group,
      targetCode,
      null,
      RCIMIWCustomMessagePolicy.normal,
      CUSTOM_MESSAGE_SERVICE,
      customData,
    );
    if (message != null) {
      ///时间字符串转时间戳
      message.sentStatus = RCIMIWSentStatus.read;
      message.messageUId = message_id;
      message.receivedStatus = RCIMIWReceivedStatus.read;
      message.direction = (userCode == myCode)
          ? RCIMIWMessageDirection.send
          : RCIMIWMessageDirection.receive;
      message.sentTime = timeStamp;
    }
    return message;
  }
}

@JsonSerializable()
class TestMap extends Object {
  TestMap(this.items);

  Map<String, String>? items;

  factory TestMap.fromJson(Map<String, dynamic> srcJson) =>
      _$TestMapFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TestMapToJson(this);
}
