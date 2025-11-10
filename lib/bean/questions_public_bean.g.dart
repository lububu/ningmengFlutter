// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questions_public_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionsPublicBean _$QuestionsPublicBeanFromJson(Map<String, dynamic> json) =>
    QuestionsPublicBean(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      (json['answerIndex'] as num?)?.toInt(),
      json['showQuestion'] as String?,
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      (json['showOptions'] as List<dynamic>?)?.map((e) => e as String).toList(),
      responseIndex: (json['responseIndex'] as num?)?.toInt() ?? 999,
    );

Map<String, dynamic> _$QuestionsPublicBeanToJson(
        QuestionsPublicBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'answerIndex': instance.answerIndex,
      'showQuestion': instance.showQuestion,
      'options': instance.options,
      'showOptions': instance.showOptions,
      'responseIndex': instance.responseIndex,
    };
