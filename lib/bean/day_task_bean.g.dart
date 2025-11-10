// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_task_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DayTaskBean _$DayTaskBeanFromJson(Map<String, dynamic> json) => DayTaskBean(
      (json['user_task_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => ToDayTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DayTaskBeanToJson(DayTaskBean instance) =>
    <String, dynamic>{
      'user_task_ids': instance.userTaskIds,
      'items': instance.items,
    };

ToDayTask _$ToDayTaskFromJson(Map<String, dynamic> json) => ToDayTask(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      json['title'] as String?,
      (json['times'] as num?)?.toInt(),
      json['place'] as String?,
      json['award'] == null
          ? null
          : Award.fromJson(json['award'] as Map<String, dynamic>),
      completedNum: (json['completedNum'] as num?)?.toInt() ?? 0,
      isTaked: json['isTaked'] as bool? ?? false,
    );

Map<String, dynamic> _$ToDayTaskToJson(ToDayTask instance) => <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'times': instance.times,
      'place': instance.place,
      'award': instance.award,
      'completedNum': instance.completedNum,
      'isTaked': instance.isTaked,
    };

Award _$AwardFromJson(Map<String, dynamic> json) => Award(
      json['type'] as String?,
      (json['count'] as num?)?.toInt(),
      (json['dataId'] as num?)?.toInt(),
      json['furniture'] == null
          ? null
          : Furniture.fromJson(json['furniture'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AwardToJson(Award instance) => <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
      'dataId': instance.dataId,
      'furniture': instance.furniture,
    };
