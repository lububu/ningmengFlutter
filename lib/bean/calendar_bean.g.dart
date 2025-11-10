// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalendarBean _$CalendarBeanFromJson(Map<String, dynamic> json) => CalendarBean(
      day: json['day'] as String?,
    )
      ..ownsTime = json['ownsTime'] as String?
      ..otherTime = json['otherTime'] as String?
      ..myMoodImg = json['myMoodImg'] as String
      ..otherMoodImg = json['otherMoodImg'] as String;

Map<String, dynamic> _$CalendarBeanToJson(CalendarBean instance) =>
    <String, dynamic>{
      'day': instance.day,
      'ownsTime': instance.ownsTime,
      'otherTime': instance.otherTime,
      'myMoodImg': instance.myMoodImg,
      'otherMoodImg': instance.otherMoodImg,
    };
