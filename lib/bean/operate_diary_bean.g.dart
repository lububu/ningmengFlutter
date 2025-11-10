// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operate_diary_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperateDiaryBean _$OperateDiaryBeanFromJson(Map<String, dynamic> json) =>
    OperateDiaryBean(
      (json['status'] as num?)?.toInt(),
      (json['keywords'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$OperateDiaryBeanToJson(OperateDiaryBean instance) =>
    <String, dynamic>{
      'status': instance.status,
      'keywords': instance.keywords,
    };
