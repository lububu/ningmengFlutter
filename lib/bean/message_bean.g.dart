// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageBean _$MessageBeanFromJson(Map<String, dynamic> json) => MessageBean(
      (json['items'] as List<dynamic>)
          .map((e) => MessageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MessageBeanToJson(MessageBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

MessageItem _$MessageItemFromJson(Map<String, dynamic> json) => MessageItem(
      json['type'] as String?,
      json['content'] as String?,
      json['go_title'] as String?,
      json['skip_title'] as String?,
      (json['data_id'] as num?)?.toInt(),
      json['mood'] as String?,
    );

Map<String, dynamic> _$MessageItemToJson(MessageItem instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'go_title': instance.goTitle,
      'skip_title': instance.skipTitle,
      'data_id': instance.dataId,
      'mood': instance.mood,
    };
