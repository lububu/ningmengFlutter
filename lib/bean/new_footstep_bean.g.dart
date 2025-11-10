// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_footstep_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewFootstepBean _$NewFootstepBeanFromJson(Map<String, dynamic> json) =>
    NewFootstepBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MikaFootstepItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NewFootstepBeanToJson(NewFootstepBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };
