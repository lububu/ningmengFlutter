// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'read_pack_message_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReadPackMessageBean _$ReadPackMessageBeanFromJson(Map<String, dynamic> json) =>
    ReadPackMessageBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReadPackMessageBeanToJson(
        ReadPackMessageBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
