// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_contract_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignContractResult _$SignContractResultFromJson(Map<String, dynamic> json) =>
    SignContractResult(
      awards: (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..has_signed = json['has_signed'] as bool?
      ..has_hatched = json['has_hatched'] as bool?
      ..hatch_time = json['hatch_time'] as String?
      ..speed_hours = (json['speed_hours'] as num?)?.toInt()
      ..start_sign_timestamp = (json['start_sign_timestamp'] as num?)?.toInt()
      ..sign_codes = (json['sign_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList();

Map<String, dynamic> _$SignContractResultToJson(SignContractResult instance) =>
    <String, dynamic>{
      'has_signed': instance.has_signed,
      'has_hatched': instance.has_hatched,
      'hatch_time': instance.hatch_time,
      'speed_hours': instance.speed_hours,
      'start_sign_timestamp': instance.start_sign_timestamp,
      'sign_codes': instance.sign_codes,
      'awards': instance.awards,
    };

Awards _$AwardsFromJson(Map<String, dynamic> json) => Awards(
      json['type'] as String?,
      furniture: json['furniture'] == null
          ? null
          : Furniture.fromJson(json['furniture'] as Map<String, dynamic>),
      footstep: json['footstep'] == null
          ? null
          : MikaFootstepItems.fromJson(
              json['footstep'] as Map<String, dynamic>),
      tale: json['tale'] == null
          ? null
          : MikaTalesItems.fromJson(json['tale'] as Map<String, dynamic>),
      count: (json['count'] as num?)?.toInt(),
      dataId: (json['dataId'] as num?)?.toInt(),
      otherData: json['otherData'],
      action: json['action'] as String?,
      source: json['source'] as String?,
      priority: (json['priority'] as num?)?.toInt() ?? 1,
      couponName: json['couponName'] as String?,
      couponImg: json['couponImg'] as String?,
    );

Map<String, dynamic> _$AwardsToJson(Awards instance) => <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
      'dataId': instance.dataId,
      'furniture': instance.furniture,
      'footstep': instance.footstep,
      'tale': instance.tale,
      'otherData': instance.otherData,
      'action': instance.action,
      'priority': instance.priority,
      'source': instance.source,
      'couponName': instance.couponName,
      'couponImg': instance.couponImg,
    };
