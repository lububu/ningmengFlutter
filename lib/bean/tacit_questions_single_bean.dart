import 'package:json_annotation/json_annotation.dart'; 
  
part 'tacit_questions_single_bean.g.dart';


@JsonSerializable()
  class TacitQuestionsSingleBean extends Object {

  @JsonKey(name: 'question')
  Question? question;

  TacitQuestionsSingleBean(this.question,);

  factory TacitQuestionsSingleBean.fromJson(Map<String, dynamic> srcJson) => _$TacitQuestionsSingleBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitQuestionsSingleBeanToJson(this);

}

  
@JsonSerializable()
  class Question extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'options')
  List<String>? options;

  Question(this.id,this.question,this.options,);

  factory Question.fromJson(Map<String, dynamic> srcJson) => _$QuestionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionToJson(this);

}

  
