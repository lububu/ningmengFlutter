// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'say_and_guess_answer_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SayAndGuessAnswerResult _$SayAndGuessAnswerResultFromJson(
        Map<String, dynamic> json) =>
    SayAndGuessAnswerResult(
      (json['score'] as num).toInt(),
      (json['status'] as num).toInt(),
      (json['remain_times'] as num).toInt(),
      (json['answers'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$SayAndGuessAnswerResultToJson(
        SayAndGuessAnswerResult instance) =>
    <String, dynamic>{
      'score': instance.score,
      'status': instance.status,
      'remain_times': instance.remainTimes,
      'answers': instance.answers,
    };
