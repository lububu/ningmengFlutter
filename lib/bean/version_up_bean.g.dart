// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'version_up_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VersionUpBean _$VersionUpBeanFromJson(Map<String, dynamic> json) =>
    VersionUpBean(
      (json['isForce'] as num?)?.toInt(),
      json['url'] as String?,
      json['description'] as String?,
      (json['version'] as num?)?.toInt(),
      json['name'] as String?,
    );

Map<String, dynamic> _$VersionUpBeanToJson(VersionUpBean instance) =>
    <String, dynamic>{
      'isForce': instance.isForce,
      'url': instance.url,
      'description': instance.description,
      'version': instance.version,
      'name': instance.name,
    };
