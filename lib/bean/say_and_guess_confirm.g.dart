// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'say_and_guess_confirm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SayAndGuessConfirm _$SayAndGuessConfirmFromJson(Map<String, dynamic> json) =>
    SayAndGuessConfirm(
      (json['id'] as num).toInt(),
      json['group_id'] as String,
    );

Map<String, dynamic> _$SayAndGuessConfirmToJson(SayAndGuessConfirm instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
    };
