// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_questions_complete_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitQuestionsCompleteBean _$TacitQuestionsCompleteBeanFromJson(
        Map<String, dynamic> json) =>
    TacitQuestionsCompleteBean(
      (json['id'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      json['user_code'] as String?,
      (json['questions'] as List<dynamic>?)
          ?.map((e) => QuestionsPublicBean.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['score'] as num?)?.toInt(),
      json['create_time'] as String?,
      (json['answer_index'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      json['answer_time'] as String?,
    );

Map<String, dynamic> _$TacitQuestionsCompleteBeanToJson(
        TacitQuestionsCompleteBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'user_code': instance.userCode,
      'questions': instance.questions,
      'score': instance.score,
      'create_time': instance.createTime,
      'answer_index': instance.answerIndex,
      'answer_time': instance.answerTime,
    };
