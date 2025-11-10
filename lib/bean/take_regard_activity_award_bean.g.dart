// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_regard_activity_award_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TakeRegardActivityAwardBean _$TakeRegardActivityAwardBeanFromJson(
        Map<String, dynamic> json) =>
    TakeRegardActivityAwardBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..stones = (json['stones'] as num?)?.toInt();

Map<String, dynamic> _$TakeRegardActivityAwardBeanToJson(
        TakeRegardActivityAwardBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'stones': instance.stones,
      'awards': instance.awards,
    };
