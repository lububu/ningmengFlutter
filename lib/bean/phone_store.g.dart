// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneStoreData _$PhoneStoreDataFromJson(Map<String, dynamic> json) =>
    PhoneStoreData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Furniture.fromJson(e as Map<String, dynamic>))
          .toList(),
      time: (json['time'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PhoneStoreDataToJson(PhoneStoreData instance) =>
    <String, dynamic>{
      'items': instance.items,
      'time': instance.time,
    };
