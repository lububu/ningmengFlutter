// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_picture_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitPictureBean _$TacitPictureBeanFromJson(Map<String, dynamic> json) =>
    TacitPictureBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => TacitPictureItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitPictureBeanToJson(TacitPictureBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

TacitPictureItems _$TacitPictureItemsFromJson(Map<String, dynamic> json) =>
    TacitPictureItems(
      (json['id'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      (json['score'] as num?)?.toInt(),
      json['user_code'] as String?,
      json['create_time'] as String?,
    );

Map<String, dynamic> _$TacitPictureItemsToJson(TacitPictureItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'score': instance.score,
      'user_code': instance.userCode,
      'create_time': instance.createTime,
    };
