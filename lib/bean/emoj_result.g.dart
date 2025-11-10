// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emoj_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmojResult _$EmojResultFromJson(Map<String, dynamic> json) => EmojResult(
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EmojResultToJson(EmojResult instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      icon: json['icon'] as String?,
      sort: (json['sort'] as num?)?.toInt(),
      display: json['display'] as bool?,
      emojis: (json['emojis'] as List<dynamic>?)
          ?.map((e) => Emojis.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'sort': instance.sort,
      'display': instance.display,
      'emojis': instance.emojis,
    };

Emojis _$EmojisFromJson(Map<String, dynamic> json) => Emojis(
      (json['id'] as num).toInt(),
      json['name'] as String?,
      (json['cate'] as num?)?.toInt(),
      json['image'] as String?,
      (json['sort'] as num?)?.toInt(),
      json['display'] as bool?,
    );

Map<String, dynamic> _$EmojisToJson(Emojis instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cate': instance.cate,
      'image': instance.image,
      'sort': instance.sort,
      'display': instance.display,
    };
