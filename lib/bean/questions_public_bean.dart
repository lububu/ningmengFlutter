import 'package:json_annotation/json_annotation.dart';

part 'questions_public_bean.g.dart';


@JsonSerializable()
class QuestionsPublicBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'answerIndex')
  int? answerIndex;

  @JsonKey(name: 'showQuestion')
  String? showQuestion;

  @JsonKey(name: 'options')
  List<String>? options;

  @JsonKey(name: 'showOptions')
  List<String>? showOptions;

  int? responseIndex;

  QuestionsPublicBean(this.id,this.question,this.answerIndex,this.showQuestion,this.options,this.showOptions,{this.responseIndex = 999});

  factory QuestionsPublicBean.fromJson(Map<String, dynamic> srcJson) => _$QuestionsPublicBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionsPublicBeanToJson(this);

}

  
