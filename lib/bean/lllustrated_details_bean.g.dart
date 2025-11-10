// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lllustrated_details_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LllustratedDetailsBean _$LllustratedDetailsBeanFromJson(
        Map<String, dynamic> json) =>
    LllustratedDetailsBean(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['furniture_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['furnitures'] as List<dynamic>?)
          ?.map((e) => Furnitures.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LllustratedDetailsBeanToJson(
        LllustratedDetailsBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'furniture_ids': instance.furnitureIds,
      'furnitures': instance.furnitures,
    };

Furnitures _$FurnituresFromJson(Map<String, dynamic> json) => Furnitures(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['cateName'] as String?,
      json['parentCateName'] as String?,
      json['img'] as String?,
      json['pop_img'] as String?,
      (json['grade'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FurnituresToJson(Furnitures instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cateName': instance.cateName,
      'parentCateName': instance.parentCateName,
      'img': instance.img,
      'pop_img': instance.popImg,
      'grade': instance.grade,
    };
