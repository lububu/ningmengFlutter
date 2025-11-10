// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picture_question_set_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PictureQuestionSetBean _$PictureQuestionSetBeanFromJson(
        Map<String, dynamic> json) =>
    PictureQuestionSetBean(
      json['isSolicited'] as bool,
      (json['questions'] as List<dynamic>?)
          ?.map(
              (e) => PictureQuestionSetItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PictureQuestionSetBeanToJson(
        PictureQuestionSetBean instance) =>
    <String, dynamic>{
      'isSolicited': instance.isSolicited,
      'questions': instance.questions,
    };

PictureQuestionSetItem _$PictureQuestionSetItemFromJson(
        Map<String, dynamic> json) =>
    PictureQuestionSetItem(
      (json['id'] as num).toInt(),
      json['question'] as String,
      json['isCustom'] as bool,
      json['tip'] as String,
      (json['fish'] as num).toInt(),
      json['title'] as String,
      json['track'] as String,
    );

Map<String, dynamic> _$PictureQuestionSetItemToJson(
        PictureQuestionSetItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'isCustom': instance.isCustom,
      'tip': instance.tip,
      'fish': instance.fish,
      'track': instance.track,
      'title': instance.title,
    };
