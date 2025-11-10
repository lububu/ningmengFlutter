import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/act_answer_detail_result.dart';
import 'package:mika/bean/tacit_audio_bean.dart';
import 'package:mika/bean/tacit_questions_bean.dart';

part 'tacit_main_bean.g.dart';

@JsonSerializable()
class TacitMainBean extends Object {
  @JsonKey(name: 'items')
  List<TacitMainItem>? items;

  @JsonKey(name: 'new_perform')
  ActAnswerDetailResult? newPerform;

  @JsonKey(name: 'new_picture')
  TacitBean? newPicture;

  @JsonKey(name: 'new_audio')
  TacitAudioItem? newAudio;

  @JsonKey(name: 'new_question')
  TacitQuestionsItem? newQuestion;

  TacitMainBean(this.items, this.newPerform, this.newPicture, this.newQuestion);

  factory TacitMainBean.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitMainBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitMainBeanToJson(this);
}

@JsonSerializable()
class TacitMainItem extends Object {
  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'mika_no')
  String? mikaNo;

  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'correct')
  int? correct;

  TacitMainItem(
    this.userCode,
    this.mikaNo,
    this.total,
    this.correct,
  );

  factory TacitMainItem.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitMainItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitMainItemToJson(this);
}

@JsonSerializable()
class TacitBean extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'remain_times')
  int? remainTimes;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'system_time')
  String? systemTime;

  TacitBean(this.id, this.userCode, this.status,
      {this.question, this.remainTimes, this.createTime, this.systemTime});

  factory TacitBean.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitBeanToJson(this);
}
