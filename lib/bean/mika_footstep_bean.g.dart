// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mika_footstep_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MikaFootstepBean _$MikaFootstepBeanFromJson(Map<String, dynamic> json) =>
    MikaFootstepBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MikaFootstepItems.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['totalNumber'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MikaFootstepBeanToJson(MikaFootstepBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'totalNumber': instance.totalNumber,
    };

MikaFootstepItems _$MikaFootstepItemsFromJson(Map<String, dynamic> json) =>
    MikaFootstepItems(
      json['create_time'] as String?,
      (json['finish_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['sort'] as num?)?.toInt(),
      json['no_auto_show'] as bool?,
    )..intro = json['intro'] as String?;

Map<String, dynamic> _$MikaFootstepItemsToJson(MikaFootstepItems instance) =>
    <String, dynamic>{
      'create_time': instance.createTime,
      'finish_codes': instance.finishCodes,
      'id': instance.id,
      'name': instance.name,
      'intro': instance.intro,
      'img': instance.img,
      'sort': instance.sort,
      'no_auto_show': instance.autoShow,
    };
