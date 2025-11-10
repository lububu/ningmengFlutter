// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commemorate_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommemorateData _$CommemorateDataFromJson(Map<String, dynamic> json) =>
    CommemorateData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CommemorateItemsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CommemorateDataToJson(CommemorateData instance) =>
    <String, dynamic>{
      'items': instance.items?.map((e) => e.toJson()).toList(),
    };

CommemorateItemsData _$CommemorateItemsDataFromJson(
        Map<String, dynamic> json) =>
    CommemorateItemsData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      date: json['date'] as String?,
      style: (json['style'] as num?)?.toInt(),
      is_repeat: json['is_repeat'] as bool?,
      type: (json['type'] as num?)?.toInt(),
      allNumCount: (json['allNumCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CommemorateItemsDataToJson(
        CommemorateItemsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'date': instance.date,
      'style': instance.style,
      'is_repeat': instance.is_repeat,
      'type': instance.type,
      'allNumCount': instance.allNumCount,
    };
