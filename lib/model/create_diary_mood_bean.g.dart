// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_diary_mood_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateDiaryMoodBean _$CreateDiaryMoodBeanFromJson(Map<String, dynamic> json) =>
    CreateDiaryMoodBean(
      imgUrl: json['imgUrl'] as String?,
      isSelected: json['isSelected'] as bool?,
      describe: json['describe'] as String?,
      time: json['time'] as String?,
    );

Map<String, dynamic> _$CreateDiaryMoodBeanToJson(
        CreateDiaryMoodBean instance) =>
    <String, dynamic>{
      'imgUrl': instance.imgUrl,
      'isSelected': instance.isSelected,
      'describe': instance.describe,
      'time': instance.time,
    };
