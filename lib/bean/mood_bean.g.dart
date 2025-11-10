// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoodBean _$MoodBeanFromJson(Map<String, dynamic> json) => MoodBean(
      json['moodStr'] as String,
      (json['day'] as num).toInt(),
      json['time'] as String,
    );

Map<String, dynamic> _$MoodBeanToJson(MoodBean instance) => <String, dynamic>{
      'moodStr': instance.moodStr,
      'day': instance.day,
      'time': instance.time,
    };
