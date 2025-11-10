// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roulette_lottery_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RouletteLotteryBean _$RouletteLotteryBeanFromJson(Map<String, dynamic> json) =>
    RouletteLotteryBean(
      (json['fish'] as num?)?.toInt(),
      (json['stones'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RouletteLotteryBeanToJson(
        RouletteLotteryBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'stones': instance.stones,
      'awards': instance.awards,
    };
