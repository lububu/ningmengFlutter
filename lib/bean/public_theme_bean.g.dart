// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_theme_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicThemeBean _$PublicThemeBeanFromJson(Map<String, dynamic> json) =>
    PublicThemeBean(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['ticket_img'] as String?,
      json['ticket_name'] as String?,
      json['ticket_intro'] as String?,
    );

Map<String, dynamic> _$PublicThemeBeanToJson(PublicThemeBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'ticket_img': instance.ticketImg,
      'ticket_name': instance.ticketName,
      'ticket_intro': instance.ticketIntro,
    };
