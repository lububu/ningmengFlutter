// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_questions_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitQuestionsBean _$TacitQuestionsBeanFromJson(Map<String, dynamic> json) =>
    TacitQuestionsBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => TacitQuestionsItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitQuestionsBeanToJson(TacitQuestionsBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

TacitQuestionsItem _$TacitQuestionsItemFromJson(Map<String, dynamic> json) =>
    TacitQuestionsItem(
      (json['id'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      (json['group_id'] as num?)?.toInt(),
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

Map<String, dynamic> _$TacitQuestionsItemToJson(TacitQuestionsItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'group_id': instance.groupId,
      'user_code': instance.userCode,
      'questions': instance.questions,
      'score': instance.score,
      'create_time': instance.createTime,
      'answer_index': instance.answerIndex,
      'answer_time': instance.answerTime,
    };
