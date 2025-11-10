// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DecorationConfig _$DecorationConfigFromJson(Map<String, dynamic> json) =>
    DecorationConfig(
      rooms: (json['rooms'] as List<dynamic>)
          .map((e) => Room.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DecorationConfigToJson(DecorationConfig instance) =>
    <String, dynamic>{
      'rooms': instance.rooms,
    };

Room _$RoomFromJson(Map<String, dynamic> json) => Room(
      roles: (json['roles'] as List<dynamic>)
          .map((e) => Furniture.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: (json['id'] as num).toInt(),
      type: (json['type'] as num).toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      sort: (json['sort'] as num).toInt(),
      locked: json['locked'] as bool? ?? false,
      diverHeight: (json['diverHeight'] as num?)?.toInt() ?? 134,
    );

Map<String, dynamic> _$RoomToJson(Room instance) => <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'sort': instance.sort,
      'locked': instance.locked,
      'roles': instance.roles,
      'width': instance.width,
      'height': instance.height,
      'diverHeight': instance.diverHeight,
    };
