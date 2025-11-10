// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finish_footstep_to_tale_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FinishFootstepToTaleBean _$FinishFootstepToTaleBeanFromJson(
        Map<String, dynamic> json) =>
    FinishFootstepToTaleBean(
      json['capital'] == null
          ? null
          : Capital.fromJson(json['capital'] as Map<String, dynamic>),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FinishFootstepToTaleBeanToJson(
        FinishFootstepToTaleBean instance) =>
    <String, dynamic>{
      'capital': instance.capital,
      'awards': instance.awards,
    };

Capital _$CapitalFromJson(Map<String, dynamic> json) => Capital(
      (json['fish'] as num).toInt(),
      (json['stones'] as num).toInt(),
    );

Map<String, dynamic> _$CapitalToJson(Capital instance) => <String, dynamic>{
      'fish': instance.fish,
      'stones': instance.stones,
    };
