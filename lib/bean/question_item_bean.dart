import 'package:json_annotation/json_annotation.dart'; 
  
part 'question_item_bean.g.dart';


@JsonSerializable()
  class QuestionItemBean extends Object {

  @JsonKey(name: 'answer_codes')
  List<String>? answerCodes;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'question')
  Question? question;

  @JsonKey(name: 'items')
  List<Answer>? items;

  QuestionItemBean(this.answerCodes,this.createTime,this.status,this.question,this.items,);

  factory QuestionItemBean.fromJson(Map<String, dynamic> srcJson) => _$QuestionItemBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionItemBeanToJson(this);

}

  
@JsonSerializable()
  class Question extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'title')
  String? title;

  Question(this.id,this.title,);

  factory Question.fromJson(Map<String, dynamic> srcJson) => _$QuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionToJson(this);

}

  
@JsonSerializable()
  class Answer extends Object {

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'create_time')
  String? createTime;

  Answer(this.content,this.userCode,this.createTime,);

  factory Answer.fromJson(Map<String, dynamic> srcJson) => _$AnswerFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AnswerToJson(this);

}

  
