// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_item_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionItemBean _$QuestionItemBeanFromJson(Map<String, dynamic> json) =>
    QuestionItemBean(
      (json['answer_codes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      json['create_time'] as String?,
      (json['status'] as num?)?.toInt(),
      json['question'] == null
          ? null
          : Question.fromJson(json['question'] as Map<String, dynamic>),
      (json['items'] as List<dynamic>?)
          ?.map((e) => Answer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuestionItemBeanToJson(QuestionItemBean instance) =>
    <String, dynamic>{
      'answer_codes': instance.answerCodes,
      'create_time': instance.createTime,
      'status': instance.status,
      'question': instance.question,
      'items': instance.items,
    };

Question _$QuestionFromJson(Map<String, dynamic> json) => Question(
      (json['id'] as num?)?.toInt(),
      json['title'] as String?,
    );

Map<String, dynamic> _$QuestionToJson(Question instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

Answer _$AnswerFromJson(Map<String, dynamic> json) => Answer(
      json['content'] as String?,
      json['user_code'] as String?,
      json['create_time'] as String?,
    );

Map<String, dynamic> _$AnswerToJson(Answer instance) => <String, dynamic>{
      'content': instance.content,
      'user_code': instance.userCode,
      'create_time': instance.createTime,
    };
