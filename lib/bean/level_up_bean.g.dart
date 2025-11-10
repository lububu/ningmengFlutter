// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_up_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LevelUpBean _$LevelUpBeanFromJson(Map<String, dynamic> json) => LevelUpBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => LevelUpItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LevelUpBeanToJson(LevelUpBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

LevelUpItem _$LevelUpItemFromJson(Map<String, dynamic> json) => LevelUpItem(
      (json['room'] as num?)?.toInt(),
      (json['level'] as num?)?.toInt(),
      (json['yoke'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => LevelUpAwards.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['furniture'] as List<dynamic>?)
          ?.map((e) => LevelUpFurniture.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LevelUpItemToJson(LevelUpItem instance) =>
    <String, dynamic>{
      'room': instance.room,
      'level': instance.level,
      'yoke': instance.yoke,
      'awards': instance.awards,
      'furniture': instance.furniture,
    };

LevelUpAwards _$LevelUpAwardsFromJson(Map<String, dynamic> json) =>
    LevelUpAwards(
      json['type'] as String?,
      (json['count'] as num?)?.toInt(),
      (json['dataId'] as num?)?.toInt(),
      json['furniture'] == null
          ? null
          : LevelUpAwardFurniture.fromJson(
              json['furniture'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LevelUpAwardsToJson(LevelUpAwards instance) =>
    <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
      'dataId': instance.dataId,
      'furniture': instance.furniture,
    };

LevelUpAwardFurniture _$LevelUpAwardFurnitureFromJson(
        Map<String, dynamic> json) =>
    LevelUpAwardFurniture(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
    );

Map<String, dynamic> _$LevelUpAwardFurnitureToJson(
        LevelUpAwardFurniture instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
    };

LevelUpFurniture _$LevelUpFurnitureFromJson(Map<String, dynamic> json) =>
    LevelUpFurniture(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      json['pop_img'] as String?,
      json['cate'] == null
          ? null
          : Cates.fromJson(json['cate'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LevelUpFurnitureToJson(LevelUpFurniture instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'pop_img': instance.popImg,
      'cate': instance.cate,
    };
