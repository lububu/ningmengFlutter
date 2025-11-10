// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameBean _$GameBeanFromJson(Map<String, dynamic> json) => GameBean(
      (json['id'] as num?)?.toInt(),
      json['question'] as String?,
      json['answer'] as String?,
      json['type'] as String?,
      json['img'] as String?,
      json['answer_video'] as String?,
      json['tip'] as String?,
      json['mika_tip'] as String?,
      (json['sort'] as num?)?.toInt(),
      json['is_multiple'] as bool?,
      json['right_choise'] as bool?,
      answerNum: (json['answerNum'] as num?)?.toInt() ?? 0,
      isGetHint: json['isGetHint'] as bool? ?? false,
    );

Map<String, dynamic> _$GameBeanToJson(GameBean instance) => <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'answer': instance.answer,
      'type': instance.type,
      'img': instance.img,
      'answer_video': instance.answerVideo,
      'tip': instance.tip,
      'mika_tip': instance.mikaTip,
      'sort': instance.sort,
      'is_multiple': instance.isMultiple,
      'right_choise': instance.rightChoise,
      'answerNum': instance.answerNum,
      'isGetHint': instance.isGetHint,
    };
