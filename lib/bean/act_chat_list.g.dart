// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'act_chat_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActChatList _$ActChatListFromJson(Map<String, dynamic> json) => ActChatList(
      (json['items'] as List<dynamic>)
          .map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActChatListToJson(ActChatList instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      (json['id'] as num).toInt(),
      (json['perform_item_id'] as num).toInt(),
      json['user_code'] as String?,
      json['type'] as String?,
      json['context'] as String?,
      message_id: json['message_id'] as String?,
      createTime: json['create_time'] as String?,
      timeStamp: (json['time_stamp'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'perform_item_id': instance.performItemId,
      'user_code': instance.userCode,
      'type': instance.type,
      'context': instance.context,
      'message_id': instance.message_id,
      'create_time': instance.createTime,
      'time_stamp': instance.timeStamp,
    };

TestMap _$TestMapFromJson(Map<String, dynamic> json) => TestMap(
      (json['items'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
    );

Map<String, dynamic> _$TestMapToJson(TestMap instance) => <String, dynamic>{
      'items': instance.items,
    };
