// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_vip_good_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListVipGoodBean _$ListVipGoodBeanFromJson(Map<String, dynamic> json) =>
    ListVipGoodBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => ListVipGoodItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['user_vips'] as List<dynamic>?)
          ?.map((e) => UserVipItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListVipGoodBeanToJson(ListVipGoodBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'user_vips': instance.userVips,
    };

ListVipGoodItem _$ListVipGoodItemFromJson(Map<String, dynamic> json) =>
    ListVipGoodItem(
      json['product_id'] as String?,
      json['type'] as String?,
      (json['price'] as num?)?.toDouble(),
      (json['day'] as num?)?.toInt(),
      json['name'] as String?,
      json['discount_txt'] as String?,
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['daily_awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListVipGoodItemToJson(ListVipGoodItem instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'type': instance.type,
      'price': instance.price,
      'day': instance.day,
      'name': instance.name,
      'discount_txt': instance.discountTxt,
      'awards': instance.awards,
      'daily_awards': instance.dailyAwards,
    };

UserVipItem _$UserVipItemFromJson(Map<String, dynamic> json) => UserVipItem(
      json['type'] as String?,
      (json['expire'] as num?)?.toInt(),
      json['has_take'] as bool?,
    );

Map<String, dynamic> _$UserVipItemToJson(UserVipItem instance) =>
    <String, dynamic>{
      'type': instance.type,
      'expire': instance.expire,
      'has_take': instance.hasTake,
    };
