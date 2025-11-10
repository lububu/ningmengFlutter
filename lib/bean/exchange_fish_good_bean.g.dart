// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_fish_good_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeFishGoodBean _$ExchangeFishGoodBeanFromJson(
        Map<String, dynamic> json) =>
    ExchangeFishGoodBean(
      (json['fish'] as num?)?.toInt(),
      (json['stone'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ExchangeFishGoodBeanToJson(
        ExchangeFishGoodBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'stone': instance.stone,
    };
