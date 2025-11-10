// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_qa_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DayQaBean _$DayQaBeanFromJson(Map<String, dynamic> json) => DayQaBean(
      (json['status'] as num?)?.toInt(),
      json['next_time'] as String?,
      (json['questions'] as List<dynamic>?)
          ?.map((e) => Questions.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DayQaBeanToJson(DayQaBean instance) => <String, dynamic>{
      'status': instance.status,
      'next_time': instance.nextTime,
      'questions': instance.questions,
    };

Questions _$QuestionsFromJson(Map<String, dynamic> json) => Questions(
      (json['answer_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      json['create_time'] as String?,
      (json['status'] as num?)?.toInt(),
      json['question'] == null
          ? null
          : Question.fromJson(json['question'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$QuestionsToJson(Questions instance) => <String, dynamic>{
      'answer_codes': instance.answerCodes,
      'create_time': instance.createTime,
      'status': instance.status,
      'question': instance.question,
    };

Question _$QuestionFromJson(Map<String, dynamic> json) => Question(
      (json['id'] as num?)?.toInt(),
      json['title'] as String?,
    );

Map<String, dynamic> _$QuestionToJson(Question instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
