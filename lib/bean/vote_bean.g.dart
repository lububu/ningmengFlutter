// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vote_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoteBean _$VoteBeanFromJson(Map<String, dynamic> json) => VoteBean(
      (json['vote_count'] as num?)?.toInt(),
      (json['today_count'] as num?)?.toInt(),
      (json['limit_count'] as num?)?.toInt(),
      (json['taken_award_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$VoteBeanToJson(VoteBean instance) => <String, dynamic>{
      'vote_count': instance.voteCount,
      'today_count': instance.todayCount,
      'limit_count': instance.limitCount,
      'taken_award_ids': instance.takenAwardIds,
    };
