// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'version_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VersionBean _$VersionBeanFromJson(Map<String, dynamic> json) => VersionBean(
      (json['isForce'] as num?)?.toInt(),
      json['url'] as String?,
      json['description'] as String?,
      (json['version'] as num?)?.toInt(),
      json['name'] as String?,
    );

Map<String, dynamic> _$VersionBeanToJson(VersionBean instance) =>
    <String, dynamic>{
      'isForce': instance.isForce,
      'url': instance.url,
      'description': instance.description,
      'version': instance.version,
      'name': instance.name,
    };
