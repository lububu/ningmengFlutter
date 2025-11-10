// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diamond_page_buy_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiamondPageBuyBean _$DiamondPageBuyBeanFromJson(Map<String, dynamic> json) =>
    DiamondPageBuyBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => DiamondPageBuyItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['paid_product_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      json['has_taken'] as bool?,
    );

Map<String, dynamic> _$DiamondPageBuyBeanToJson(DiamondPageBuyBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'paid_product_ids': instance.paidProductIds,
      'has_taken': instance.hasTaken,
    };

DiamondPageBuyItem _$DiamondPageBuyItemFromJson(Map<String, dynamic> json) =>
    DiamondPageBuyItem(
      json['product_id'] as String?,
      (json['stone'] as num?)?.toInt(),
      (json['price'] as num?)?.toDouble(),
      (json['sort'] as num?)?.toInt(),
      json['display'] as bool?,
      (json['fish'] as num?)?.toInt(),
      json['img'] as String?,
    );

Map<String, dynamic> _$DiamondPageBuyItemToJson(DiamondPageBuyItem instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'stone': instance.stone,
      'price': instance.price,
      'sort': instance.sort,
      'display': instance.display,
      'fish': instance.fish,
      'img': instance.img,
    };
