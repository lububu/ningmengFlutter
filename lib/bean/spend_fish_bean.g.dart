// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spend_fish_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpendFishBean _$SpendFishBeanFromJson(Map<String, dynamic> json) =>
    SpendFishBean(
      fish: (json['fish'] as num?)?.toInt(),
      stones: (json['stones'] as num?)?.toInt(),
      adCoupon: (json['ad_coupon'] as num?)?.toInt(),
      vips: (json['vips'] as List<dynamic>?)
          ?.map((e) => Vips.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..otherVips = (json['other_vips'] as List<dynamic>?)
        ?.map((e) => Vips.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$SpendFishBeanToJson(SpendFishBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'stones': instance.stones,
      'ad_coupon': instance.adCoupon,
      'vips': instance.vips,
      'other_vips': instance.otherVips,
    };

Vips _$VipsFromJson(Map<String, dynamic> json) => Vips(
      json['type'] as String,
      (json['expire'] as num).toInt(),
    );

Map<String, dynamic> _$VipsToJson(Vips instance) => <String, dynamic>{
      'type': instance.type,
      'expire': instance.expire,
    };
