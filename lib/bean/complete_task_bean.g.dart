// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_task_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompleteTaskBean _$CompleteTaskBeanFromJson(Map<String, dynamic> json) =>
    CompleteTaskBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CompleteTaskBeanToJson(CompleteTaskBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
