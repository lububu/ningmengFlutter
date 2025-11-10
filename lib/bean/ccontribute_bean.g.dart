// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ccontribute_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CcontributeBean _$CcontributeBeanFromJson(Map<String, dynamic> json) =>
    CcontributeBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CcontributeBeanToJson(CcontributeBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      json['user_code'] as String?,
      (json['make_fish'] as num?)?.toInt(),
      (json['spend_fish'] as num?)?.toInt(),
      (json['yoke'] as num?)?.toInt(),
      json['inviter'] as bool?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'user_code': instance.userCode,
      'make_fish': instance.makeFish,
      'spend_fish': instance.spendFish,
      'yoke': instance.yoke,
      'inviter': instance.inviter,
    };
