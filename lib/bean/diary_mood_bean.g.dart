// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_mood_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiaryMoodBean _$DiaryMoodBeanFromJson(Map<String, dynamic> json) =>
    DiaryMoodBean(
      (json['items'] as List<dynamic>)
          .map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DiaryMoodBeanToJson(DiaryMoodBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      (json['id'] as num).toInt(),
      json['user_code'] as String,
      json['mood'] as String,
      json['time'] as String,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'user_code': instance.userCode,
      'mood': instance.mood,
      'time': instance.time,
    };
