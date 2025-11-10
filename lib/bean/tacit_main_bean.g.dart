// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_main_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitMainBean _$TacitMainBeanFromJson(Map<String, dynamic> json) =>
    TacitMainBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => TacitMainItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['new_perform'] == null
          ? null
          : ActAnswerDetailResult.fromJson(
              json['new_perform'] as Map<String, dynamic>),
      json['new_picture'] == null
          ? null
          : TacitBean.fromJson(json['new_picture'] as Map<String, dynamic>),
      json['new_question'] == null
          ? null
          : TacitQuestionsItem.fromJson(
              json['new_question'] as Map<String, dynamic>),
    )..newAudio = json['new_audio'] == null
        ? null
        : TacitAudioItem.fromJson(json['new_audio'] as Map<String, dynamic>);

Map<String, dynamic> _$TacitMainBeanToJson(TacitMainBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'new_perform': instance.newPerform,
      'new_picture': instance.newPicture,
      'new_audio': instance.newAudio,
      'new_question': instance.newQuestion,
    };

TacitMainItem _$TacitMainItemFromJson(Map<String, dynamic> json) =>
    TacitMainItem(
      json['user_code'] as String?,
      json['mika_no'] as String?,
      (json['total'] as num?)?.toInt(),
      (json['correct'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TacitMainItemToJson(TacitMainItem instance) =>
    <String, dynamic>{
      'user_code': instance.userCode,
      'mika_no': instance.mikaNo,
      'total': instance.total,
      'correct': instance.correct,
    };

TacitBean _$TacitBeanFromJson(Map<String, dynamic> json) => TacitBean(
      (json['id'] as num?)?.toInt(),
      json['user_code'] as String?,
      (json['status'] as num?)?.toInt(),
      question: json['question'] as String?,
      remainTimes: (json['remain_times'] as num?)?.toInt(),
      createTime: json['create_time'] as String?,
      systemTime: json['system_time'] as String?,
    );

Map<String, dynamic> _$TacitBeanToJson(TacitBean instance) => <String, dynamic>{
      'id': instance.id,
      'user_code': instance.userCode,
      'question': instance.question,
      'status': instance.status,
      'remain_times': instance.remainTimes,
      'create_time': instance.createTime,
      'system_time': instance.systemTime,
    };
