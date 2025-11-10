// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CacheData _$CacheDataFromJson(Map<String, dynamic> json) => CacheData(
      json['data'] as String,
      (json['cacheTime'] as num).toInt(),
      (json['validDuration'] as num).toInt(),
    );

Map<String, dynamic> _$CacheDataToJson(CacheData instance) => <String, dynamic>{
      'data': instance.data,
      'cacheTime': instance.cacheTime,
      'validDuration': instance.validDuration,
    };
