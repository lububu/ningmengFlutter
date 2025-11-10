// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picture_question_submit_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PictureQuestionSubmitBean _$PictureQuestionSubmitBeanFromJson(
        Map<String, dynamic> json) =>
    PictureQuestionSubmitBean(
      (json['tacitPictureId'] as num).toInt(),
      (json['answerList'] as List<dynamic>?)
          ?.map((e) =>
              PictureQuestionSubmitItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PictureQuestionSubmitBeanToJson(
        PictureQuestionSubmitBean instance) =>
    <String, dynamic>{
      'tacitPictureId': instance.tacitPictureId,
      'answerList': instance.answerList,
    };

PictureQuestionSubmitItem _$PictureQuestionSubmitItemFromJson(
        Map<String, dynamic> json) =>
    PictureQuestionSubmitItem(
      (json['answers'] as List<dynamic>).map((e) => e as String).toList(),
      (json['answerIndex'] as num).toInt(),
      json['showTip'] as bool,
    );

Map<String, dynamic> _$PictureQuestionSubmitItemToJson(
        PictureQuestionSubmitItem instance) =>
    <String, dynamic>{
      'answers': instance.answers,
      'answerIndex': instance.answerIndex,
      'showTip': instance.showTip,
    };
