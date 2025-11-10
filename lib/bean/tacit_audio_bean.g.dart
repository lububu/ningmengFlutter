// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_audio_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitAudioBean _$TacitAudioBeanFromJson(Map<String, dynamic> json) =>
    TacitAudioBean(
      (json['items'] as List<dynamic>)
          .map((e) => TacitAudioItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitAudioBeanToJson(TacitAudioBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

TacitAudioItem _$TacitAudioItemFromJson(Map<String, dynamic> json) =>
    TacitAudioItem(
      json['group_id'] as String?,
      (json['id'] as num).toInt(),
      (json['status'] as num?)?.toInt(),
      (json['score'] as num?)?.toInt(),
      json['user_code'] as String?,
      json['audio'] as String?,
      json['question'] == null
          ? null
          : TacitAudioItemQuestion.fromJson(
              json['question'] as Map<String, dynamic>),
      (json['remain_times'] as num?)?.toInt(),
      (json['answers'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['create_time'] as String?,
    );

Map<String, dynamic> _$TacitAudioItemToJson(TacitAudioItem instance) =>
    <String, dynamic>{
      'group_id': instance.groupId,
      'id': instance.id,
      'status': instance.status,
      'score': instance.score,
      'user_code': instance.userCode,
      'question': instance.question,
      'remain_times': instance.remainTimes,
      'create_time': instance.createTime,
      'audio': instance.audio,
      'answers': instance.answers,
    };

TacitAudioItemQuestion _$TacitAudioItemQuestionFromJson(
        Map<String, dynamic> json) =>
    TacitAudioItemQuestion(
      json['img'] as String,
      json['video'] as String,
      (json['answerImgs'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$TacitAudioItemQuestionToJson(
        TacitAudioItemQuestion instance) =>
    <String, dynamic>{
      'img': instance.img,
      'video': instance.video,
      'answerImgs': instance.answerImgs,
    };
