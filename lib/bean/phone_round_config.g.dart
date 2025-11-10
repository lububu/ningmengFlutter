// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_round_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneRoundConfig _$PhoneRoundConfigFromJson(Map<String, dynamic> json) =>
    PhoneRoundConfig(
      (json['items'] as List<dynamic>?)
          ?.map((e) => RoundConfigItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PhoneRoundConfigToJson(PhoneRoundConfig instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

RoundConfigItems _$RoundConfigItemsFromJson(Map<String, dynamic> json) =>
    RoundConfigItems(
      json['cate'] as String,
      (json['children'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RoundConfigItemsToJson(RoundConfigItems instance) =>
    <String, dynamic>{
      'cate': instance.cate,
      'children': instance.children,
    };
