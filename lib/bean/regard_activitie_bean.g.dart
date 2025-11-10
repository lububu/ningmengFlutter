// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'regard_activitie_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegardActivitieBean _$RegardActivitieBeanFromJson(Map<String, dynamic> json) =>
    RegardActivitieBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => RegardActivitieItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RegardActivitieBeanToJson(
        RegardActivitieBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

RegardActivitieItem _$RegardActivitieItemFromJson(Map<String, dynamic> json) =>
    RegardActivitieItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      (json['goods'] as List<dynamic>?)
          ?.map((e) => RegardActivitieGood.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['good_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      (json['expire'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RegardActivitieItemToJson(
        RegardActivitieItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'goods': instance.goods,
      'good_ids': instance.goodIds,
      'expire': instance.expire,
    };

RegardActivitieGood _$RegardActivitieGoodFromJson(Map<String, dynamic> json) =>
    RegardActivitieGood(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      (json['activity_id'] as num?)?.toInt(),
      json['product_id'] as String?,
      (json['price'] as num?)?.toDouble(),
      (json['stone'] as num?)?.toInt(),
      (json['fish'] as num?)?.toInt(),
      (json['ad_coupon'] as num?)?.toInt(),
      (json['sort'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RegardActivitieGoodToJson(
        RegardActivitieGood instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'activity_id': instance.activityId,
      'product_id': instance.productId,
      'price': instance.price,
      'stone': instance.stone,
      'fish': instance.fish,
      'ad_coupon': instance.adCoupon,
      'sort': instance.sort,
    };
