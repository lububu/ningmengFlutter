// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interaction_message_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InteractionMessageBean _$InteractionMessageBeanFromJson(
        Map<String, dynamic> json) =>
    InteractionMessageBean(
      (json['items'] as List<dynamic>?)
          ?.map(
              (e) => InteractionMessageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InteractionMessageBeanToJson(
        InteractionMessageBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

InteractionMessageItem _$InteractionMessageItemFromJson(
        Map<String, dynamic> json) =>
    InteractionMessageItem(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      (json['data_id'] as num?)?.toInt(),
      json['create_time'] as String?,
      json['title'] as String?,
    );

Map<String, dynamic> _$InteractionMessageItemToJson(
        InteractionMessageItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'data_id': instance.dataId,
      'create_time': instance.createTime,
      'title': instance.title,
    };
