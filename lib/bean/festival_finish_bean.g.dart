// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'festival_finish_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FestivalFinishBean _$FestivalFinishBeanFromJson(Map<String, dynamic> json) =>
    FestivalFinishBean(
      (json['fish'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FestivalFinishBeanToJson(FestivalFinishBean instance) =>
    <String, dynamic>{
      'fish': instance.fish,
      'awards': instance.awards,
    };
