// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_vip_daily_award_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TakeVipDailyAwardBean _$TakeVipDailyAwardBeanFromJson(
        Map<String, dynamic> json) =>
    TakeVipDailyAwardBean(
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TakeVipDailyAwardBeanToJson(
        TakeVipDailyAwardBean instance) =>
    <String, dynamic>{
      'awards': instance.awards,
    };
