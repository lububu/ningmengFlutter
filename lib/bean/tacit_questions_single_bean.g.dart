// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_questions_single_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitQuestionsSingleBean _$TacitQuestionsSingleBeanFromJson(
        Map<String, dynamic> json) =>
    TacitQuestionsSingleBean(
      json['question'] == null
          ? null
          : Question.fromJson(json['question'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TacitQuestionsSingleBeanToJson(
        TacitQuestionsSingleBean instance) =>
    <String, dynamic>{
      'question': instance.question,
    };

Question _$QuestionFromJson(Map<String, dynamic> json) => Question(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$QuestionToJson(Question instance) => <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'options': instance.options,
    };
