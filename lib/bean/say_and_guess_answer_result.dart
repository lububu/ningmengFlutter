import 'package:json_annotation/json_annotation.dart'; 
  
part 'say_and_guess_answer_result.g.dart';


@JsonSerializable()
  class SayAndGuessAnswerResult extends Object {

  @JsonKey(name: 'score')
  int score;

  @JsonKey(name: 'status')
  int status;

  @JsonKey(name: 'remain_times')
  int remainTimes;

  @JsonKey(name: 'answers')
  List<String> answers;

  SayAndGuessAnswerResult(this.score,this.status,this.remainTimes,this.answers,);

  factory SayAndGuessAnswerResult.fromJson(Map<String, dynamic> srcJson) => _$SayAndGuessAnswerResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SayAndGuessAnswerResultToJson(this);

}

  
