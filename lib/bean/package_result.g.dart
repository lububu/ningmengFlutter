// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackageResult _$PackageResultFromJson(Map<String, dynamic> json) =>
    PackageResult(
      (json['items'] as List<dynamic>?)
          ?.map((e) => PackageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PackageResultToJson(PackageResult instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

PackageItem _$PackageItemFromJson(Map<String, dynamic> json) => PackageItem(
      json['name'] as String,
      json['intro'] as String,
      json['img'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$PackageItemToJson(PackageItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'intro': instance.intro,
      'img': instance.img,
      'count': instance.count,
      'type': instance.type,
    };
