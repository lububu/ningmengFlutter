// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_perform_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitPerformBean _$TacitPerformBeanFromJson(Map<String, dynamic> json) =>
    TacitPerformBean(
      (json['items'] as List<dynamic>?)
          ?.map(
              (e) => ActAnswerDetailResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitPerformBeanToJson(TacitPerformBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };
