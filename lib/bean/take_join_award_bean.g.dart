// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_join_award_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TakeJoinAwardBean _$TakeJoinAwardBeanFromJson(Map<String, dynamic> json) =>
    TakeJoinAwardBean(
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['fish'] as num?)?.toInt(),
      (json['stones'] as num?)?.toInt(),
      (json['ad_coupon'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TakeJoinAwardBeanToJson(TakeJoinAwardBean instance) =>
    <String, dynamic>{
      'awards': instance.awards,
      'fish': instance.fish,
      'stones': instance.stones,
      'ad_coupon': instance.adCoupon,
    };
