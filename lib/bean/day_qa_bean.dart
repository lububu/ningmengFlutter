import 'package:json_annotation/json_annotation.dart'; 
  
part 'day_qa_bean.g.dart';


@JsonSerializable()
  class DayQaBean extends Object {

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'next_time')
  String? nextTime;

  @JsonKey(name: 'questions')
  List<Questions>? questions;

  DayQaBean(this.status,this.nextTime,this.questions,);

  factory DayQaBean.fromJson(Map<String, dynamic> srcJson) => _$DayQaBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DayQaBeanToJson(this);

}

  
@JsonSerializable()
  class Questions extends Object {

  @JsonKey(name: 'answer_codes')
  List<String>? answerCodes;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'question')
  Question? question;

  Questions(this.answerCodes,this.createTime,this.status,this.question,);

  factory Questions.fromJson(Map<String, dynamic> srcJson) => _$QuestionsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionsToJson(this);

}

  
@JsonSerializable()
  class Question extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'title')
  String? title;

  Question(this.id, this.title,);

  factory Question.fromJson(Map<String, dynamic> srcJson) => _$QuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionToJson(this);

}

  
