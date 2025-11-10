// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_activity_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicActivityBean _$PublicActivityBeanFromJson(Map<String, dynamic> json) =>
    PublicActivityBean(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['start_time'] as num?)?.toInt(),
      (json['end_time'] as num?)?.toInt(),
      json['detail_img'] as String?,
      (json['make_count'] as num?)?.toInt(),
      (json['ssr_total'] as num?)?.toInt(),
      (json['sr_total'] as num?)?.toInt(),
      (json['ssr_furniture_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['sr_furniture_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['exchange_stone'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PublicActivityBeanToJson(PublicActivityBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'detail_img': instance.detailImg,
      'make_count': instance.makeCount,
      'ssr_total': instance.ssrTotal,
      'sr_total': instance.srTotal,
      'ssr_furniture_ids': instance.ssrFurnitureIds,
      'sr_furniture_ids': instance.srFurnitureIds,
      'exchange_stone': instance.exchangeStone,
    };
