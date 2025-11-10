// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeBean _$ExchangeBeanFromJson(Map<String, dynamic> json) => ExchangeBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExchangeBeanToJson(ExchangeBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
