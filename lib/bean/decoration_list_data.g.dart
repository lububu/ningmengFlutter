// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'decoration_list_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DecorationListData _$DecorationListDataFromJson(Map<String, dynamic> json) =>
    DecorationListData(
      (json['items'] as List<dynamic>?)
          ?.map((e) => DecorationListItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DecorationListDataToJson(DecorationListData instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

DecorationListItems _$DecorationListItemsFromJson(Map<String, dynamic> json) =>
    DecorationListItems(
      (json['id'] as num).toInt(),
      json['name'] as String?,
      json['decorations'] as String?,
      json['type'] as String?,
      (json['count'] as num?)?.toInt(),
      json['isUnlock'] as bool?,
    )..room = json['room'] == null
        ? null
        : Room.fromJson(json['room'] as Map<String, dynamic>);

Map<String, dynamic> _$DecorationListItemsToJson(
        DecorationListItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'decorations': instance.decorations,
      'type': instance.type,
      'count': instance.count,
      'isUnlock': instance.isUnlock,
      'room': instance.room,
    };
