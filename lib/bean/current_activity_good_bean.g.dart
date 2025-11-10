// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_activity_good_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentActivityGoodBean _$CurrentActivityGoodBeanFromJson(
        Map<String, dynamic> json) =>
    CurrentActivityGoodBean(
      json['hasTaken'] as bool?,
      (json['coupon'] as num?)?.toInt(),
      (json['items'] as List<dynamic>?)
          ?.map((e) =>
              CurrentActivityGoodItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..activity = json['activity'] == null
          ? null
          : CurrentGoodActivity.fromJson(
              json['activity'] as Map<String, dynamic>)
      ..theme = json['theme'] == null
          ? null
          : BlueprintBean.fromJson(json['theme'] as Map<String, dynamic>);

Map<String, dynamic> _$CurrentActivityGoodBeanToJson(
        CurrentActivityGoodBean instance) =>
    <String, dynamic>{
      'hasTaken': instance.hasTaken,
      'coupon': instance.coupon,
      'items': instance.items,
      'activity': instance.activity,
      'theme': instance.theme,
    };

CurrentActivityGoodItem _$CurrentActivityGoodItemFromJson(
        Map<String, dynamic> json) =>
    CurrentActivityGoodItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      (json['price'] as num?)?.toDouble(),
      json['product_id'] as String?,
      (json['coupon'] as num?)?.toInt(),
      (json['fish'] as num?)?.toInt(),
      (json['stone'] as num?)?.toInt(),
      json['img'] as String?,
      (json['pay_count'] as num?)?.toInt(),
      (json['limit_num'] as num?)?.toInt(),
      json['discount_txt'] as String?,
      json['isShowOverlay'] as bool?,
    );

Map<String, dynamic> _$CurrentActivityGoodItemToJson(
        CurrentActivityGoodItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'product_id': instance.productId,
      'coupon': instance.coupon,
      'fish': instance.fish,
      'stone': instance.stone,
      'img': instance.img,
      'pay_count': instance.payCount,
      'limit_num': instance.limitNum,
      'discount_txt': instance.discounTxt,
      'isShowOverlay': instance.isShowOverlay,
    };

CurrentGoodActivity _$CurrentGoodActivityFromJson(Map<String, dynamic> json) =>
    CurrentGoodActivity(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['start_time'] as num?)?.toInt(),
      (json['end_time'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CurrentGoodActivityToJson(
        CurrentGoodActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };
