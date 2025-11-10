import 'package:json_annotation/json_annotation.dart';

part 'group_tacit_questions_bean.g.dart';


@JsonSerializable()
class GroupTacitQuestionsBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'questions')
  List<Questions>? questions;

  GroupTacitQuestionsBean(this.id,this.questions,);

  factory GroupTacitQuestionsBean.fromJson(Map<String, dynamic> srcJson) => _$GroupTacitQuestionsBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GroupTacitQuestionsBeanToJson(this);

}


@JsonSerializable()
class Questions extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'tip')
  String? tip;

  @JsonKey(name: 'options')
  List<String>? options;

  @JsonKey(name: 'showQuestion')
  String? showQuestion;

  @JsonKey(name: 'showOptions')
  List<String>? showOptions;

  //答案下标
  int? answerIndex;

  // 是否换过题
  bool? isChange;

  Questions(this.id,this.question,this.tip,this.options,this.showQuestion,this.showOptions,{this.answerIndex = 999, this.isChange = false});

  factory Questions.fromJson(Map<String, dynamic> srcJson) => _$QuestionsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionsToJson(this);

}

  
