// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_list_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumListBean _$AlbumListBeanFromJson(Map<String, dynamic> json) =>
    AlbumListBean(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => AlbumListItemBean.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AlbumListBeanToJson(AlbumListBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

AlbumListItemBean _$AlbumListItemBeanFromJson(Map<String, dynamic> json) =>
    AlbumListItemBean(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      cover: json['cover'] as String?,
      cover_type: (json['cover_type'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      create_time: json['create_time'] as String?,
    );

Map<String, dynamic> _$AlbumListItemBeanToJson(AlbumListItemBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cover': instance.cover,
      'cover_type': instance.cover_type,
      'count': instance.count,
      'create_time': instance.create_time,
    };
