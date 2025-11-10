import 'package:json_annotation/json_annotation.dart'; 
  
part 'act_answer_data.g.dart';


@JsonSerializable()
  class ActAnswerData extends Object {

  @JsonKey(name: 'score')
  int score;

  @JsonKey(name: 'status')
  int status;

  @JsonKey(name: 'remain_times')
  int remainTimes;

  @JsonKey(name: 'answers')
  List<Answers> answers;

  ActAnswerData(this.score,this.status,this.remainTimes,this.answers,);

  factory ActAnswerData.fromJson(Map<String, dynamic> srcJson) => _$ActAnswerDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActAnswerDataToJson(this);

}

  
@JsonSerializable()
  class Answers extends Object {

  @JsonKey(name: 'answer')
  String answer;

  @JsonKey(name: 'answerTime')
  String answerTime;

  Answers(this.answer,this.answerTime,);

  factory Answers.fromJson(Map<String, dynamic> srcJson) => _$AnswersFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AnswersToJson(this);

}

  
