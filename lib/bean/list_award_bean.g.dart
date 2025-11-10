// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_award_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListAwardBean _$ListAwardBeanFromJson(Map<String, dynamic> json) =>
    ListAwardBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => ListAward.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListAwardBeanToJson(ListAwardBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

ListAward _$ListAwardFromJson(Map<String, dynamic> json) => ListAward(
      (json['rate'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListAwardToJson(ListAward instance) => <String, dynamic>{
      'rate': instance.rate,
      'awards': instance.awards,
    };
