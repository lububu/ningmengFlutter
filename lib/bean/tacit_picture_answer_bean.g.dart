// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_picture_answer_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitPictureAnswerBean _$TacitPictureAnswerBeanFromJson(
        Map<String, dynamic> json) =>
    TacitPictureAnswerBean(
      (json['score'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      json['user_code'] as String?,
      (json['questions'] as List<dynamic>?)
          ?.map((e) =>
              TacitPictureAnswerQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitPictureAnswerBeanToJson(
        TacitPictureAnswerBean instance) =>
    <String, dynamic>{
      'score': instance.score,
      'status': instance.status,
      'user_code': instance.userCode,
      'questions': instance.questions,
    };

TacitPictureAnswerQuestion _$TacitPictureAnswerQuestionFromJson(
        Map<String, dynamic> json) =>
    TacitPictureAnswerQuestion(
      json['question'] as String?,
      json['tip'] as String?,
      json['mikaTip'] as String?,
      json['track'] as String?,
      (json['answers'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$TacitPictureAnswerQuestionToJson(
        TacitPictureAnswerQuestion instance) =>
    <String, dynamic>{
      'question': instance.question,
      'tip': instance.tip,
      'mikaTip': instance.mikaTip,
      'track': instance.track,
      'answers': instance.answers,
    };
