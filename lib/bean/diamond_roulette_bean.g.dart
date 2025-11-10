// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diamond_roulette_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiamondRouletteBean _$DiamondRouletteBeanFromJson(Map<String, dynamic> json) =>
    DiamondRouletteBean(
      json['hasTaken'] as bool?,
      (json['remainTimes'] as num?)?.toInt(),
      (json['lastLotteryTime'] as num?)?.toInt(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => DiamondRouletteItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DiamondRouletteBeanToJson(
        DiamondRouletteBean instance) =>
    <String, dynamic>{
      'hasTaken': instance.hasTaken,
      'remainTimes': instance.remainTimes,
      'lastLotteryTime': instance.lastLotteryTime,
      'items': instance.items,
    };

DiamondRouletteItem _$DiamondRouletteItemFromJson(Map<String, dynamic> json) =>
    DiamondRouletteItem(
      (json['id'] as num?)?.toInt(),
      json['type'] as String?,
      (json['num'] as num?)?.toInt(),
      json['display'] as bool?,
    );

Map<String, dynamic> _$DiamondRouletteItemToJson(
        DiamondRouletteItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'num': instance.num,
      'display': instance.display,
    };
