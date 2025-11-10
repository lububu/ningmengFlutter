// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'say_and_guess_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SayAndGuessResult _$SayAndGuessResultFromJson(Map<String, dynamic> json) =>
    SayAndGuessResult(
      (json['id'] as num).toInt(),
      json['img'] as String,
      json['video'] as String,
    );

Map<String, dynamic> _$SayAndGuessResultToJson(SayAndGuessResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'video': instance.video,
    };
