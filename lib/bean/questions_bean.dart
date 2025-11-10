import 'package:json_annotation/json_annotation.dart';

part 'questions_bean.g.dart';


@JsonSerializable()
class QuestionsBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'options')
  List<String>? options;

  //答案下标
  int? answerIndex;

  QuestionsBean(this.id, this.question,this.options,this.answerIndex);

  factory QuestionsBean.fromJson(Map<String, dynamic> srcJson) => _$QuestionsBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$QuestionsBeanToJson(this);

}

  
