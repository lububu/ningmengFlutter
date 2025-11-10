// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lllustrated_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LllustratedBean _$LllustratedBeanFromJson(Map<String, dynamic> json) =>
    LllustratedBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => LllustratedItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['obtained_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$LllustratedBeanToJson(LllustratedBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'obtained_ids': instance.obtainedIds,
    };

LllustratedItem _$LllustratedItemFromJson(Map<String, dynamic> json) =>
    LllustratedItem(
      (json['id'] as num).toInt(),
      json['name'] as String,
      json['img'] as String,
      (json['furniture_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      (json['sort'] as num).toInt(),
      json['display'] as bool,
    );

Map<String, dynamic> _$LllustratedItemToJson(LllustratedItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'furniture_ids': instance.furnitureIds,
      'sort': instance.sort,
      'display': instance.display,
    };
