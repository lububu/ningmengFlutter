// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiaryBean _$DiaryBeanFromJson(Map<String, dynamic> json) => DiaryBean(
      (json['items'] as List<dynamic>)
          .map((e) => DiaryItemBean.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DiaryBeanToJson(DiaryBean instance) => <String, dynamic>{
      'items': instance.items,
    };

DiaryItemBean _$DiaryItemBeanFromJson(Map<String, dynamic> json) =>
    DiaryItemBean(
      (json['id'] as num).toInt(),
      json['user_code'] as String,
      json['name'] as String,
      json['mood'] as String,
      json['content'] as String,
      json['image'] as String,
      json['time'] as String,
      (json['comments'] as List<dynamic>)
          .map((e) => Comments.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DiaryItemBeanToJson(DiaryItemBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_code': instance.userCode,
      'name': instance.name,
      'mood': instance.mood,
      'content': instance.content,
      'image': instance.image,
      'time': instance.time,
      'comments': instance.comments,
    };

Comments _$CommentsFromJson(Map<String, dynamic> json) => Comments(
      json['user_code'] as String,
      json['content'] as String,
      json['time'] as String,
    );

Map<String, dynamic> _$CommentsToJson(Comments instance) => <String, dynamic>{
      'user_code': instance.userCode,
      'content': instance.content,
      'time': instance.time,
    };
