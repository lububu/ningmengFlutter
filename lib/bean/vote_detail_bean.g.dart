// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vote_detail_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoteDetailBean _$VoteDetailBeanFromJson(Map<String, dynamic> json) =>
    VoteDetailBean(
      json['activity'] == null
          ? null
          : PublicActivityBean.fromJson(
              json['activity'] as Map<String, dynamic>),
      json['theme'] == null
          ? null
          : PublicThemeBean.fromJson(json['theme'] as Map<String, dynamic>),
      json['champion'] == null
          ? null
          : Champion.fromJson(json['champion'] as Map<String, dynamic>),
      (json['vote_awards'] as List<dynamic>?)
          ?.map((e) => Vote_awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['vote_user'] == null
          ? null
          : Vote_user.fromJson(json['vote_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VoteDetailBeanToJson(VoteDetailBean instance) =>
    <String, dynamic>{
      'activity': instance.activity,
      'theme': instance.theme,
      'champion': instance.champion,
      'vote_awards': instance.voteAwards,
      'vote_user': instance.voteUser,
    };

Champion _$ChampionFromJson(Map<String, dynamic> json) => Champion(
      json['img'] as String?,
      (json['vote_count'] as num?)?.toInt(),
      json['user_name'] as String?,
    );

Map<String, dynamic> _$ChampionToJson(Champion instance) => <String, dynamic>{
      'img': instance.img,
      'vote_count': instance.voteCount,
      'user_name': instance.userName,
    };

Vote_awards _$Vote_awardsFromJson(Map<String, dynamic> json) => Vote_awards(
      (json['count'] as num?)?.toInt(),
      (json['id'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$Vote_awardsToJson(Vote_awards instance) =>
    <String, dynamic>{
      'count': instance.count,
      'id': instance.id,
      'awards': instance.awards,
    };

Vote_user _$Vote_userFromJson(Map<String, dynamic> json) => Vote_user(
      (json['vote_count'] as num?)?.toInt(),
      (json['today_count'] as num?)?.toInt(),
      (json['limit_count'] as num?)?.toInt(),
      (json['taken_award_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$Vote_userToJson(Vote_user instance) => <String, dynamic>{
      'vote_count': instance.voteCount,
      'today_count': instance.todayCount,
      'limit_count': instance.limitCount,
      'taken_award_ids': instance.takenAwardIds,
    };
