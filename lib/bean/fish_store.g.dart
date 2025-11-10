// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fish_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FishStore _$FishStoreFromJson(Map<String, dynamic> json) => FishStore(
      (json['user_mikas'] as List<dynamic>?)
          ?.map((e) => User_mikas.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FishStoreToJson(FishStore instance) => <String, dynamic>{
      'user_mikas': instance.userMikas,
      'items': instance.items,
    };

User_mikas _$User_mikasFromJson(Map<String, dynamic> json) => User_mikas(
      json['user_code'] as String,
      (json['make_fish'] as num).toInt(),
      (json['spend_fish'] as num).toInt(),
      (json['yoke'] as num).toInt(),
    );

Map<String, dynamic> _$User_mikasToJson(User_mikas instance) =>
    <String, dynamic>{
      'user_code': instance.userCode,
      'make_fish': instance.makeFish,
      'spend_fish': instance.spendFish,
      'yoke': instance.yoke,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      json['create_time'] as String,
      (json['fish'] as num).toInt(),
      json['desc'] as String,
      json['user_code'] as String?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'create_time': instance.createTime,
      'fish': instance.fish,
      'desc': instance.desc,
      'user_code': instance.user_code,
    };
