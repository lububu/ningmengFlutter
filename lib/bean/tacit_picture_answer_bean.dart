import 'package:json_annotation/json_annotation.dart'; 
  
part 'tacit_picture_answer_bean.g.dart';


@JsonSerializable()
  class TacitPictureAnswerBean extends Object {

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'questions')
  List<TacitPictureAnswerQuestion>? questions;

  TacitPictureAnswerBean(this.score,this.status,this.userCode,this.questions,);

  factory TacitPictureAnswerBean.fromJson(Map<String, dynamic> srcJson) => _$TacitPictureAnswerBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureAnswerBeanToJson(this);

}

  
@JsonSerializable()
  class TacitPictureAnswerQuestion extends Object {

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'tip')
  String? tip;

  @JsonKey(name: 'mikaTip')
  String? mikaTip;

  @JsonKey(name: 'track')
  String? track;

  @JsonKey(name: 'answers')
  List<String>? answers;

  TacitPictureAnswerQuestion(this.question,this.tip,this.mikaTip,this.track,this.answers,);

  factory TacitPictureAnswerQuestion.fromJson(Map<String, dynamic> srcJson) => _$TacitPictureAnswerQuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureAnswerQuestionToJson(this);

}

  
