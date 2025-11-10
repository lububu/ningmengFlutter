// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_pack_messages_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PagePackMessagesBean _$PagePackMessagesBeanFromJson(
        Map<String, dynamic> json) =>
    PagePackMessagesBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => PagePackMessagesItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PagePackMessagesBeanToJson(
        PagePackMessagesBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

PagePackMessagesItem _$PagePackMessagesItemFromJson(
        Map<String, dynamic> json) =>
    PagePackMessagesItem(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      (json['create_time'] as num?)?.toInt(),
      json['title'] as String?,
      json['content'] as String?,
      json['img'] as String?,
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['has_taken'] as bool?,
    );

Map<String, dynamic> _$PagePackMessagesItemToJson(
        PagePackMessagesItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'create_time': instance.createTime,
      'title': instance.title,
      'content': instance.content,
      'img': instance.img,
      'awards': instance.awards,
      'has_taken': instance.hasTaken,
    };
