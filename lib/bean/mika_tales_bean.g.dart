// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mika_tales_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MikaTalesBean _$MikaTalesBeanFromJson(Map<String, dynamic> json) =>
    MikaTalesBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MikaTalesItems.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['totalNumber'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MikaTalesBeanToJson(MikaTalesBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'totalNumber': instance.totalNumber,
    };

MikaTalesItems _$MikaTalesItemsFromJson(Map<String, dynamic> json) =>
    MikaTalesItems(
      json['create_time'] as String?,
      (json['finish_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      (json['imgs'] as List<dynamic>?)?.map((e) => e as String).toList(),
      (json['sort'] as num?)?.toInt(),
      json['required'] as bool?,
      json['no_auto_show'] as bool?,
    );

Map<String, dynamic> _$MikaTalesItemsToJson(MikaTalesItems instance) =>
    <String, dynamic>{
      'create_time': instance.createTime,
      'finish_codes': instance.finishCodes,
      'id': instance.id,
      'name': instance.name,
      'imgs': instance.imgs,
      'sort': instance.sort,
      'required': instance.required,
      'no_auto_show': instance.noAutoShow,
    };
