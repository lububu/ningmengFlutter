// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_tale_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewTaleBean _$NewTaleBeanFromJson(Map<String, dynamic> json) => NewTaleBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MikaTalesItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NewTaleBeanToJson(NewTaleBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };
