// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tacit_picture_detail_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TacitPictureDetailBean _$TacitPictureDetailBeanFromJson(
        Map<String, dynamic> json) =>
    TacitPictureDetailBean(
      (json['id'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      (json['score'] as num?)?.toInt(),
      json['user_code'] as String?,
      json['create_time'] as String?,
      (json['questions'] as List<dynamic>?)
          ?.map((e) =>
              TacitPictureDetailQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TacitPictureDetailBeanToJson(
        TacitPictureDetailBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'score': instance.score,
      'user_code': instance.userCode,
      'create_time': instance.createTime,
      'questions': instance.questions,
    };

TacitPictureDetailQuestion _$TacitPictureDetailQuestionFromJson(
        Map<String, dynamic> json) =>
    TacitPictureDetailQuestion(
      json['question'] as String?,
      json['tip'] as String?,
      json['isCustom'] as bool?,
      json['mikaTip'] as String?,
      (json['fish'] as num?)?.toInt(),
      (json['remainTimes'] as num?)?.toInt(),
      json['isFinish'] as bool?,
      json['isRight'] as bool?,
      json['track'] as String?,
      (json['answers'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['showTip'] as bool?,
      isHint: json['isHint'] as bool? ?? false,
      hintText: json['hintText'] as String? ?? '',
      chance: (json['chance'] as num?)?.toInt() ?? 5,
    )
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?;

Map<String, dynamic> _$TacitPictureDetailQuestionToJson(
        TacitPictureDetailQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'title': instance.title,
      'tip': instance.tip,
      'isCustom': instance.isCustom,
      'mikaTip': instance.mikaTip,
      'fish': instance.fish,
      'remainTimes': instance.remainTimes,
      'isFinish': instance.isFinish,
      'isRight': instance.isRight,
      'track': instance.track,
      'answers': instance.answers,
      'showTip': instance.showTip,
      'isHint': instance.isHint,
      'hintText': instance.hintText,
      'chance': instance.chance,
    };
