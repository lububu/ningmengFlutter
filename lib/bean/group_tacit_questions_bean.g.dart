// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_tacit_questions_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupTacitQuestionsBean _$GroupTacitQuestionsBeanFromJson(
        Map<String, dynamic> json) =>
    GroupTacitQuestionsBean(
      (json['id'] as num?)?.toInt(),
      (json['questions'] as List<dynamic>?)
          ?.map((e) => Questions.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GroupTacitQuestionsBeanToJson(
        GroupTacitQuestionsBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questions': instance.questions,
    };

Questions _$QuestionsFromJson(Map<String, dynamic> json) => Questions(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      json['tip'] as String?,
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['showQuestion'] as String?,
      (json['showOptions'] as List<dynamic>?)?.map((e) => e as String).toList(),
      answerIndex: (json['answerIndex'] as num?)?.toInt() ?? 999,
      isChange: json['isChange'] as bool? ?? false,
    );

Map<String, dynamic> _$QuestionsToJson(Questions instance) => <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'tip': instance.tip,
      'options': instance.options,
      'showQuestion': instance.showQuestion,
      'showOptions': instance.showOptions,
      'answerIndex': instance.answerIndex,
      'isChange': instance.isChange,
    };
