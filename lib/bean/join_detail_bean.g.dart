// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_detail_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinDetailBean _$JoinDetailBeanFromJson(Map<String, dynamic> json) =>
    JoinDetailBean(
      json['activity'] == null
          ? null
          : PublicActivityBean.fromJson(
              json['activity'] as Map<String, dynamic>),
      json['theme'] == null
          ? null
          : PublicThemeBean.fromJson(json['theme'] as Map<String, dynamic>),
      json['joinUser'] == null
          ? null
          : JoinUser.fromJson(json['joinUser'] as Map<String, dynamic>),
      json['last_activity'] == null
          ? null
          : Last_activity.fromJson(
              json['last_activity'] as Map<String, dynamic>),
      json['lastJoinUser'] == null
          ? null
          : LastJoinUser.fromJson(json['lastJoinUser'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JoinDetailBeanToJson(JoinDetailBean instance) =>
    <String, dynamic>{
      'activity': instance.activity,
      'theme': instance.theme,
      'joinUser': instance.joinUser,
      'last_activity': instance.lastActivity,
      'lastJoinUser': instance.lastJoinUser,
    };

JoinUser _$JoinUserFromJson(Map<String, dynamic> json) => JoinUser(
      json['img'] as String?,
      json['decoration'] as String?,
    );

Map<String, dynamic> _$JoinUserToJson(JoinUser instance) => <String, dynamic>{
      'img': instance.img,
      'decoration': instance.decoration,
    };

Last_activity _$Last_activityFromJson(Map<String, dynamic> json) =>
    Last_activity(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['start_time'] as num?)?.toInt(),
      (json['end_time'] as num?)?.toInt(),
    );

Map<String, dynamic> _$Last_activityToJson(Last_activity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

LastJoinUser _$LastJoinUserFromJson(Map<String, dynamic> json) => LastJoinUser(
      json['has_taken'] as bool?,
      (json['status'] as num?)?.toInt(),
      (json['rate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LastJoinUserToJson(LastJoinUser instance) =>
    <String, dynamic>{
      'has_taken': instance.hasTaken,
      'status': instance.status,
      'rate': instance.rate,
    };
