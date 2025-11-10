// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'say_and_guess_chat_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SayAndGuessChatList _$SayAndGuessChatListFromJson(Map<String, dynamic> json) =>
    SayAndGuessChatList(
      (json['items'] as List<dynamic>)
          .map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SayAndGuessChatListToJson(
        SayAndGuessChatList instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      (json['id'] as num).toInt(),
      (json['audio_item_id'] as num?)?.toInt(),
      json['user_code'] as String?,
      json['type'] as String?,
      json['context'] as String?,
      json['create_time'] as String?,
      json['message_id'] as String?,
      (json['time_stamp'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'audio_item_id': instance.audioItemId,
      'user_code': instance.userCode,
      'type': instance.type,
      'context': instance.context,
      'create_time': instance.createTime,
      'message_id': instance.messageId,
      'time_stamp': instance.timeStamp,
    };
