// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_detail_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumDetailBean _$AlbumDetailBeanFromJson(Map<String, dynamic> json) =>
    AlbumDetailBean(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      cover: json['cover'] as String?,
      create_time: json['create_time'] as String?,
      pictures: (json['pictures'] as List<dynamic>?)
          ?.map((e) => AlbumDetailItemBean.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..aaaaa = (json['aaaaa'] as num?)?.toInt();

Map<String, dynamic> _$AlbumDetailBeanToJson(AlbumDetailBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'aaaaa': instance.aaaaa,
      'name': instance.name,
      'cover': instance.cover,
      'create_time': instance.create_time,
      'pictures': instance.pictures,
    };

AlbumDetailItemBean _$AlbumDetailItemBeanFromJson(Map<String, dynamic> json) =>
    AlbumDetailItemBean(
      id: (json['id'] as num?)?.toInt(),
      note: json['note'] as String?,
      image: json['image'] as String?,
      create_time: json['create_time'] as String?,
    );

Map<String, dynamic> _$AlbumDetailItemBeanToJson(
        AlbumDetailItemBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'note': instance.note,
      'image': instance.image,
      'create_time': instance.create_time,
    };

AlbumUploadItemBean _$AlbumUploadItemBeanFromJson(Map<String, dynamic> json) =>
    AlbumUploadItemBean(
      note: json['note'] as String?,
      image: json['image'] as String?,
      time: json['time'] as String?,
    );

Map<String, dynamic> _$AlbumUploadItemBeanToJson(
        AlbumUploadItemBean instance) =>
    <String, dynamic>{
      'note': instance.note,
      'image': instance.image,
      'time': instance.time,
    };

AlbumPictureBean _$AlbumPictureBeanFromJson(Map<String, dynamic> json) =>
    AlbumPictureBean(
      json['time'] as String,
      (json['photoList'] as List<dynamic>)
          .map((e) => AlbumDetailItemBean.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AlbumPictureBeanToJson(AlbumPictureBean instance) =>
    <String, dynamic>{
      'time': instance.time,
      'photoList': instance.photoList,
    };
