// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'break_off_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BreakOffInfo _$BreakOffInfoFromJson(Map<String, dynamic> json) => BreakOffInfo(
      MikaBean.fromJson(json['mika'] as Map<String, dynamic>),
      UserBean.fromJson(json['user'] as Map<String, dynamic>),
      OtherInfo.fromJson(json['other_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BreakOffInfoToJson(BreakOffInfo instance) =>
    <String, dynamic>{
      'mika': instance.mika,
      'user': instance.user,
      'other_user': instance.otherUser,
    };
