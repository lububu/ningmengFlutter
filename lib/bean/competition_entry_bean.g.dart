// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_entry_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionEntryBean _$CompetitionEntryBeanFromJson(
        Map<String, dynamic> json) =>
    CompetitionEntryBean(
      (json['total'] as num?)?.toInt(),
      (json['items'] as List<dynamic>?)
          ?.map((e) => CompetitionEntryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CompetitionEntryBeanToJson(
        CompetitionEntryBean instance) =>
    <String, dynamic>{
      'total': instance.total,
      'items': instance.items,
    };

CompetitionEntryItem _$CompetitionEntryItemFromJson(
        Map<String, dynamic> json) =>
    CompetitionEntryItem(
      (json['activity_id'] as num?)?.toInt(),
      json['activity_name'] as String?,
      json['img'] as String?,
      json['user_name'] as String?,
      (json['vote_count'] as num?)?.toInt(),
      json['head'] as String?,
    );

Map<String, dynamic> _$CompetitionEntryItemToJson(
        CompetitionEntryItem instance) =>
    <String, dynamic>{
      'activity_id': instance.activityId,
      'activity_name': instance.activityName,
      'img': instance.img,
      'user_name': instance.userName,
      'vote_count': instance.voteCount,
      'head': instance.head,
    };
