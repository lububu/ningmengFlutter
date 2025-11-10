// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInfo _$SignInfoFromJson(Map<String, dynamic> json) => SignInfo(
      (json['days'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['full_award'] == null
          ? null
          : Awards.fromJson(json['full_award'] as Map<String, dynamic>),
      has_full: json['has_full'] as bool? ?? false,
    );

Map<String, dynamic> _$SignInfoToJson(SignInfo instance) => <String, dynamic>{
      'days': instance.days,
      'awards': instance.awards,
      'full_award': instance.full_award,
      'has_full': instance.has_full,
    };

SignResult _$SignResultFromJson(Map<String, dynamic> json) => SignResult(
      (json['fish'] as num).toInt(),
      (json['awards'] as List<dynamic>)
          .map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SignResultToJson(SignResult instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };

Awards _$AwardsFromJson(Map<String, dynamic> json) => Awards(
      json['type'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      furniture: json['furniture'] == null
          ? null
          : Furniture.fromJson(json['furniture'] as Map<String, dynamic>),
      isSign: json['isSign'] as bool? ?? false,
    );

Map<String, dynamic> _$AwardsToJson(Awards instance) => <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
      'isSign': instance.isSign,
      'furniture': instance.furniture,
    };
