// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stone_store_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoneStoreBean _$StoneStoreBeanFromJson(Map<String, dynamic> json) =>
    StoneStoreBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoneStoreBeanToJson(StoneStoreBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      json['create_time'] as String?,
      (json['stone'] as num?)?.toInt(),
      json['user_code'] as String?,
      json['desc'] as String?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'create_time': instance.createTime,
      'stone': instance.stone,
      'user_code': instance.userCode,
      'desc': instance.desc,
    };
