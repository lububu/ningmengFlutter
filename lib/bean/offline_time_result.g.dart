// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_time_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfflineTimeResult _$OfflineTimeResultFromJson(Map<String, dynamic> json) =>
    OfflineTimeResult(
      accrueTime: (json['accrue_time'] as num?)?.toInt(),
      award: json['award'] == null
          ? null
          : Awards.fromJson(json['award'] as Map<String, dynamic>),
      maxFish: (json['max_fish'] as num?)?.toInt(),
    )..bonus = (json['bonus'] as num?)?.toInt();

Map<String, dynamic> _$OfflineTimeResultToJson(OfflineTimeResult instance) =>
    <String, dynamic>{
      'accrue_time': instance.accrueTime,
      'max_fish': instance.maxFish,
      'bonus': instance.bonus,
      'award': instance.award,
    };

OfflineTakeResult _$OfflineTakeResultFromJson(Map<String, dynamic> json) =>
    OfflineTakeResult(
      fish: (json['fish'] as num?)?.toInt(),
      awards: (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfflineTakeResultToJson(OfflineTakeResult instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
