// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questions_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionsBean _$QuestionsBeanFromJson(Map<String, dynamic> json) =>
    QuestionsBean(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      (json['answerIndex'] as num?)?.toInt(),
    );

Map<String, dynamic> _$QuestionsBeanToJson(QuestionsBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'options': instance.options,
      'answerIndex': instance.answerIndex,
    };
