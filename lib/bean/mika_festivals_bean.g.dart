// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mika_festivals_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MikaFestivalsBean _$MikaFestivalsBeanFromJson(Map<String, dynamic> json) =>
    MikaFestivalsBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MikaFestivalItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MikaFestivalsBeanToJson(MikaFestivalsBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

MikaFestivalItem _$MikaFestivalItemFromJson(Map<String, dynamic> json) =>
    MikaFestivalItem(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      (json['day'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['time'] as num?)?.toInt(),
    )..awards = (json['awards'] as List<dynamic>?)
        ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$MikaFestivalItemToJson(MikaFestivalItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'day': instance.day,
      'name': instance.name,
      'img': instance.img,
      'time': instance.time,
      'awards': instance.awards,
    };
