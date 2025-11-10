import 'package:json_annotation/json_annotation.dart';

part 'tacit_picture_detail_bean.g.dart';

@JsonSerializable()
class TacitPictureDetailBean extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'questions')
  List<TacitPictureDetailQuestion>? questions;

  TacitPictureDetailBean(
    this.id,
    this.status,
    this.score,
    this.userCode,
    this.createTime,
    this.questions,
  );

  factory TacitPictureDetailBean.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitPictureDetailBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureDetailBeanToJson(this);
}

@JsonSerializable()
class TacitPictureDetailQuestion extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'tip')
  String? tip;

  @JsonKey(name: 'isCustom')
  bool? isCustom;

  @JsonKey(name: 'mikaTip')
  String? mikaTip;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'remainTimes')
  int? remainTimes;

  @JsonKey(name: 'isFinish')
  bool? isFinish;

  @JsonKey(name: 'isRight')
  bool? isRight;

  @JsonKey(name: 'track')
  String? track;

  @JsonKey(name: 'answers')
  List<String>? answers;

  @JsonKey(name: 'showTip')
  bool? showTip;

  // 是否获取了Mika提示
  bool? isHint;
  // Mika提示内容
  String? hintText;
  // 剩余回答次数
  int? chance;

  TacitPictureDetailQuestion(
      this.question,
      this.tip,
      this.isCustom,
      this.mikaTip,
      this.fish,
      this.remainTimes,
      this.isFinish,
      this.isRight,
      this.track,
      this.answers,
      this.showTip,
      {this.isHint = false,
      this.hintText = '',
      this.chance = 5});

  factory TacitPictureDetailQuestion.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitPictureDetailQuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureDetailQuestionToJson(this);
}
