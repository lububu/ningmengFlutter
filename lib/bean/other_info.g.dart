// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'other_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OtherInfo _$OtherInfoFromJson(Map<String, dynamic> json) => OtherInfo(
      name: json['name'] as String?,
      head: json['head'] as String?,
      code: json['code'] as String?,
      can_restore: json['can_restore'] as bool?,
      constellation: json['constellation'] as String?,
      birthday: json['birthday'] as String?,
      histories: (json['histories'] as List<dynamic>?)
          ?.map((e) => Histories.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OtherInfoToJson(OtherInfo instance) => <String, dynamic>{
      'name': instance.name,
      'head': instance.head,
      'code': instance.code,
      'can_restore': instance.can_restore,
      'constellation': instance.constellation,
      'birthday': instance.birthday,
      'histories': instance.histories,
    };

Histories _$HistoriesFromJson(Map<String, dynamic> json) => Histories(
      json['mika_no'] as String,
      json['start_time'] as String?,
      json['last_day'] as String?,
      (json['fish'] as num?)?.toInt(),
      (json['stones'] as num?)?.toInt(),
      (json['funiture_count'] as num?)?.toInt(),
    )
      ..room = (json['room'] as num?)?.toInt()
      ..name = json['name'] as String?;

Map<String, dynamic> _$HistoriesToJson(Histories instance) => <String, dynamic>{
      'mika_no': instance.mikaNo,
      'start_time': instance.startTime,
      'last_day': instance.lastDay,
      'fish': instance.fish,
      'room': instance.room,
      'stones': instance.stones,
      'funiture_count': instance.funitureCount,
      'name': instance.name,
    };
