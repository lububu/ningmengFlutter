// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lllustrated_award_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LllustratedAwardBean _$LllustratedAwardBeanFromJson(
        Map<String, dynamic> json) =>
    LllustratedAwardBean(
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['fish'] as num?)?.toInt(),
      (json['stones'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LllustratedAwardBeanToJson(
        LllustratedAwardBean instance) =>
    <String, dynamic>{
      'awards': instance.awards,
      'fish': instance.fish,
      'stones': instance.stones,
    };
