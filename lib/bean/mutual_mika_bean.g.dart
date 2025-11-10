// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutual_mika_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutualMikaBean _$MutualMikaBeanFromJson(Map<String, dynamic> json) =>
    MutualMikaBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MutualMikaBeanToJson(MutualMikaBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      json['user_code'] as String?,
      (json['make_fish'] as num?)?.toInt(),
      (json['spend_fish'] as num?)?.toInt(),
      (json['yoke'] as num?)?.toInt(),
      json['inviter'] as bool?,
      json['name'] as String?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'user_code': instance.userCode,
      'make_fish': instance.makeFish,
      'spend_fish': instance.spendFish,
      'yoke': instance.yoke,
      'inviter': instance.inviter,
      'name': instance.name,
    };
