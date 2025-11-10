// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'official_message_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfficialMessageBean _$OfficialMessageBeanFromJson(Map<String, dynamic> json) =>
    OfficialMessageBean(
      (json['user_letter_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => OfficialMessageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfficialMessageBeanToJson(
        OfficialMessageBean instance) =>
    <String, dynamic>{
      'user_letter_ids': instance.userLetterIds,
      'items': instance.items,
    };

OfficialMessageItem _$OfficialMessageItemFromJson(Map<String, dynamic> json) =>
    OfficialMessageItem(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      json['name'] as String?,
      json['create_time'] as String?,
      json['content'] as String?,
      json['shareable'] as bool?,
      (json['awards'] as List<dynamic>)
          .map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      isNotRead: json['isNotRead'] as bool? ?? false,
    );

Map<String, dynamic> _$OfficialMessageItemToJson(
        OfficialMessageItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'create_time': instance.createTime,
      'content': instance.content,
      'shareable': instance.shareable,
      'awards': instance.awards,
      'isNotRead': instance.isNotRead,
    };
