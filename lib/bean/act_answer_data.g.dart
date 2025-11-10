// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'act_answer_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActAnswerData _$ActAnswerDataFromJson(Map<String, dynamic> json) =>
    ActAnswerData(
      (json['score'] as num).toInt(),
      (json['status'] as num).toInt(),
      (json['remain_times'] as num).toInt(),
      (json['answers'] as List<dynamic>)
          .map((e) => Answers.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActAnswerDataToJson(ActAnswerData instance) =>
    <String, dynamic>{
      'score': instance.score,
      'status': instance.status,
      'remain_times': instance.remainTimes,
      'answers': instance.answers,
    };

Answers _$AnswersFromJson(Map<String, dynamic> json) => Answers(
      json['answer'] as String,
      json['answerTime'] as String,
    );

Map<String, dynamic> _$AnswersToJson(Answers instance) => <String, dynamic>{
      'answer': instance.answer,
      'answerTime': instance.answerTime,
    };
