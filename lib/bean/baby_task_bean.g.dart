// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baby_task_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BabyTaskBean _$BabyTaskBeanFromJson(Map<String, dynamic> json) => BabyTaskBean(
      (json['user_task_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => BabyDayTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BabyTaskBeanToJson(BabyTaskBean instance) =>
    <String, dynamic>{
      'user_task_ids': instance.userTaskIds,
      'items': instance.items,
    };

BabyDayTask _$BabyDayTaskFromJson(Map<String, dynamic> json) => BabyDayTask(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      json['title'] as String?,
      (json['times'] as num?)?.toInt(),
      (json['hour'] as num?)?.toInt(),
      (json['day'] as num?)?.toInt(),
      completedNum: (json['completedNum'] as num?)?.toInt() ?? 0,
      finished: json['finished'] as bool? ?? false,
    );

Map<String, dynamic> _$BabyDayTaskToJson(BabyDayTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'hour': instance.hour,
      'title': instance.title,
      'times': instance.times,
      'day': instance.day,
      'completedNum': instance.completedNum,
      'finished': instance.finished,
    };

DayFinishCache _$DayFinishCacheFromJson(Map<String, dynamic> json) =>
    DayFinishCache(
      json['date'] as String,
      (json['finishMap'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    );

Map<String, dynamic> _$DayFinishCacheToJson(DayFinishCache instance) =>
    <String, dynamic>{
      'finishMap': instance.finishMap,
      'date': instance.date,
    };

BabyFinishResult _$BabyFinishResultFromJson(Map<String, dynamic> json) =>
    BabyFinishResult(
      (json['level'] as num?)?.toInt(),
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BabyFinishResultToJson(BabyFinishResult instance) =>
    <String, dynamic>{
      'level': instance.level,
      'fish': instance.fish,
      'awards': instance.awards,
    };
