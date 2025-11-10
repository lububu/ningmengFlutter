// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_work_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListWorkBean _$ListWorkBeanFromJson(Map<String, dynamic> json) => ListWorkBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => ListWorkItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListWorkBeanToJson(ListWorkBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

ListWorkItem _$ListWorkItemFromJson(Map<String, dynamic> json) => ListWorkItem(
      (json['id'] as num?)?.toInt(),
      json['img'] as String?,
      (json['vote_count'] as num?)?.toInt(),
      json['user_name'] as String?,
    );

Map<String, dynamic> _$ListWorkItemToJson(ListWorkItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'vote_count': instance.voteCount,
      'user_name': instance.userName,
    };
