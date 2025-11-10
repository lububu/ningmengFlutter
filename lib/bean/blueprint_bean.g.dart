// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blueprint_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlueprintBean _$BlueprintBeanFromJson(Map<String, dynamic> json) =>
    BlueprintBean(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['ticket_img'] as String?,
      json['ticket_name'] as String?,
      json['ticket_intro'] as String?,
    );

Map<String, dynamic> _$BlueprintBeanToJson(BlueprintBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'ticket_img': instance.ticketImg,
      'ticket_name': instance.ticketName,
      'ticket_intro': instance.ticketIntro,
    };
