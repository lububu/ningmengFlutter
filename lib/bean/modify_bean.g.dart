// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modify_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModifyBean _$ModifyBeanFromJson(Map<String, dynamic> json) => ModifyBean(
      (json['status'] as num?)?.toInt(),
      (json['keywords'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ModifyBeanToJson(ModifyBean instance) =>
    <String, dynamic>{
      'status': instance.status,
      'keywords': instance.keywords,
    };
