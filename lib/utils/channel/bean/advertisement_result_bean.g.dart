// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advertisement_result_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdvertisementResultBean _$AdvertisementResultBeanFromJson(
        Map<String, dynamic> json) =>
    AdvertisementResultBean(
      rewardName: json['rewardName'] as String?,
      rewardAmount: (json['rewardAmount'] as num?)?.toInt(),
      rewardPropose: (json['rewardPropose'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$AdvertisementResultBeanToJson(
        AdvertisementResultBean instance) =>
    <String, dynamic>{
      'rewardName': instance.rewardName,
      'rewardAmount': instance.rewardAmount,
      'rewardPropose': instance.rewardPropose,
    };
