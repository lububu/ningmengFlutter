// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_picture_hint_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitPictureHintBean _$TacitPictureHintBeanFromJson(
        Map<String, dynamic> json) =>
    TacitPictureHintBean(
      (json['tacitPictureId'] as num?)?.toInt(),
      json['mikaTip'] as String?,
      (json['fish'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TacitPictureHintBeanToJson(
        TacitPictureHintBean instance) =>
    <String, dynamic>{
      'tacitPictureId': instance.tacitPictureId,
      'mikaTip': instance.mikaTip,
      'fish': instance.fish,
    };
