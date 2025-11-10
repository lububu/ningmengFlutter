// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_save_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumSaveBean _$AlbumSaveBeanFromJson(Map<String, dynamic> json) =>
    AlbumSaveBean(
      status: (json['status'] as num?)?.toInt(),
      keywords: (json['keywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$AlbumSaveBeanToJson(AlbumSaveBean instance) =>
    <String, dynamic>{
      'status': instance.status,
      'keywords': instance.keywords,
    };
