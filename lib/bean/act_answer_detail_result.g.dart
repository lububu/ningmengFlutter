// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'act_answer_detail_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActAnswerDetailResult _$ActAnswerDetailResultFromJson(
        Map<String, dynamic> json) =>
    ActAnswerDetailResult(
      id: (json['id'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      score: (json['score'] as num?)?.toInt(),
      userCode: json['user_code'] as String?,
      question: json['question'] as String?,
      createTime: json['create_time'] as String?,
      answers: (json['answers'] as List<dynamic>?)
          ?.map((e) => Answers.fromJson(e as Map<String, dynamic>))
          .toList(),
      remainTimes: (json['remain_times'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ActAnswerDetailResultToJson(
        ActAnswerDetailResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'score': instance.score,
      'user_code': instance.userCode,
      'question': instance.question,
      'create_time': instance.createTime,
      'remain_times': instance.remainTimes,
      'answers': instance.answers,
    };

Answers _$AnswersFromJson(Map<String, dynamic> json) => Answers(
      answer: json['answer'] as String?,
      answerTime: json['answerTime'] as String?,
    );

Map<String, dynamic> _$AnswersToJson(Answers instance) => <String, dynamic>{
      'answer': instance.answer,
      'answerTime': instance.answerTime,
    };
