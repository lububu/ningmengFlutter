// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_activity_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentActivityBean _$CurrentActivityBeanFromJson(Map<String, dynamic> json) =>
    CurrentActivityBean(
      json['design'] == null
          ? null
          : CurrentActivityItem.fromJson(
              json['design'] as Map<String, dynamic>),
      json['join'] == null
          ? null
          : CurrentActivityItem.fromJson(json['join'] as Map<String, dynamic>),
      json['vote'] == null
          ? null
          : CurrentActivityItem.fromJson(json['vote'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CurrentActivityBeanToJson(
        CurrentActivityBean instance) =>
    <String, dynamic>{
      'design': instance.design,
      'join': instance.join,
      'vote': instance.vote,
    };

CurrentActivityItem _$CurrentActivityItemFromJson(Map<String, dynamic> json) =>
    CurrentActivityItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      isShowNew: json['isShowNew'] as bool? ?? false,
      title: json['title'] as String? ?? '',
    );

Map<String, dynamic> _$CurrentActivityItemToJson(
        CurrentActivityItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'isShowNew': instance.isShowNew,
      'title': instance.title,
    };
