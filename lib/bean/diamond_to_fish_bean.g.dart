// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diamond_to_fish_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiamondToFishBean _$DiamondToFishBeanFromJson(Map<String, dynamic> json) =>
    DiamondToFishBean(
      (json['items'] as List<dynamic>)
          .map((e) => DiamondToFishItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DiamondToFishBeanToJson(DiamondToFishBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

DiamondToFishItem _$DiamondToFishItemFromJson(Map<String, dynamic> json) =>
    DiamondToFishItem(
      (json['id'] as num).toInt(),
      (json['fish'] as num).toInt(),
      (json['stone'] as num).toInt(),
      (json['sort'] as num).toInt(),
      json['display'] as bool,
      json['img'] as String,
    );

Map<String, dynamic> _$DiamondToFishItemToJson(DiamondToFishItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fish': instance.fish,
      'stone': instance.stone,
      'sort': instance.sort,
      'display': instance.display,
      'img': instance.img,
    };
