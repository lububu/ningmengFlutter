// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mika_footstep_by_time_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MikaFootstepByTimeBean _$MikaFootstepByTimeBeanFromJson(
        Map<String, dynamic> json) =>
    MikaFootstepByTimeBean(
      (json['items'] as List<dynamic>?)
          ?.map(
              (e) => MikaFootstepByTimeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MikaFootstepByTimeBeanToJson(
        MikaFootstepByTimeBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

MikaFootstepByTimeItem _$MikaFootstepByTimeItemFromJson(
        Map<String, dynamic> json) =>
    MikaFootstepByTimeItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
    );

Map<String, dynamic> _$MikaFootstepByTimeItemToJson(
        MikaFootstepByTimeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
    };
