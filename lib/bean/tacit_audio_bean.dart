import 'package:json_annotation/json_annotation.dart';

part 'tacit_audio_bean.g.dart';

@JsonSerializable()
class TacitAudioBean extends Object {
  @JsonKey(name: 'items')
  List<TacitAudioItem> items;

  TacitAudioBean(
    this.items,
  );

  factory TacitAudioBean.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitAudioBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitAudioBeanToJson(this);
}

@JsonSerializable()
class TacitAudioItem extends Object {
  @JsonKey(name: 'group_id')
  String? groupId;

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'score')
  int? score;

  ///出题方code
  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'question')
  TacitAudioItemQuestion? question;

  @JsonKey(name: 'remain_times')
  int? remainTimes;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'audio')
  String? audio;

  @JsonKey(name: 'answers')
  List<String>? answers;

  TacitAudioItem(
    this.groupId,
    this.id,
    this.status,
    this.score,
    this.userCode,
    this.audio,
    this.question,
    this.remainTimes,
    this.answers,
    this.createTime,
  );

  factory TacitAudioItem.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitAudioItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitAudioItemToJson(this);
}

@JsonSerializable()
class TacitAudioItemQuestion extends Object {
  @JsonKey(name: 'img')
  String img;

  @JsonKey(name: 'video')
  String video;

  @JsonKey(name: 'answerImgs')
  List<String> answerImgs;

  TacitAudioItemQuestion(
    this.img,
    this.video,
    this.answerImgs,
  );

  factory TacitAudioItemQuestion.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitAudioItemQuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitAudioItemQuestionToJson(this);
}
