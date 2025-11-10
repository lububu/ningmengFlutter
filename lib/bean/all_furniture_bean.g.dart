// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_furniture_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllFurnitureBean _$AllFurnitureBeanFromJson(Map<String, dynamic> json) =>
    AllFurnitureBean(
      (json['user_furniture_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => Furniture.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllFurnitureBeanToJson(AllFurnitureBean instance) =>
    <String, dynamic>{
      'user_furniture_ids': instance.userFurnitureIds,
      'items': instance.items,
    };
