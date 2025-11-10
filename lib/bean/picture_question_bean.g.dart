// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picture_question_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PictureQuestionBean _$PictureQuestionBeanFromJson(Map<String, dynamic> json) =>
    PictureQuestionBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => PictureQuestionItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PictureQuestionBeanToJson(
        PictureQuestionBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

PictureQuestionItems _$PictureQuestionItemsFromJson(
        Map<String, dynamic> json) =>
    PictureQuestionItems(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      json['title'] as String?,
      json['tip'] as String?,
      json['mika_tip'] as String?,
      (json['fish'] as num?)?.toInt(),
      isSelect: json['isSelect'] as bool? ?? false,
      isUp: json['isUp'] as bool? ?? false,
    );

Map<String, dynamic> _$PictureQuestionItemsToJson(
        PictureQuestionItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'title': instance.title,
      'tip': instance.tip,
      'mika_tip': instance.mikaTip,
      'fish': instance.fish,
      'isSelect': instance.isSelect,
      'isUp': instance.isUp,
    };
