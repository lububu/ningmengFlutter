// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'read_letter_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReadLetterBean _$ReadLetterBeanFromJson(Map<String, dynamic> json) =>
    ReadLetterBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReadLetterBeanToJson(ReadLetterBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
