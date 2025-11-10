// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meme_question_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemeQuestionBean _$MemeQuestionBeanFromJson(Map<String, dynamic> json) =>
    MemeQuestionBean(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      json['audio'] as String?,
      json['video'] as String?,
      (json['answers'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$MemeQuestionBeanToJson(MemeQuestionBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'audio': instance.audio,
      'video': instance.video,
      'answers': instance.answers,
    };
