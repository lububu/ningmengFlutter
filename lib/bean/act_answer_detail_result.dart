import 'package:json_annotation/json_annotation.dart';

part 'act_answer_detail_result.g.dart';

@JsonSerializable()
class ActAnswerDetailResult extends Object {
  @JsonKey(name: 'id')
  int? id;

  //	0为未回答，1为已回答
  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'remain_times')
  int? remainTimes;
  @JsonKey(name: 'answers')
  List<Answers>? answers;

  ActAnswerDetailResult(
      {this.id,
      this.status,
      this.score,
      this.userCode,
      this.question,
      this.createTime,
      this.answers,
      this.remainTimes});

  factory ActAnswerDetailResult.fromJson(Map<String, dynamic> srcJson) =>
      _$ActAnswerDetailResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActAnswerDetailResultToJson(this);
}

@JsonSerializable()
class Answers extends Object {
  @JsonKey(name: 'answer')
  String? answer;

  @JsonKey(name: 'answerTime')
  String? answerTime;

  Answers({
    this.answer,
    this.answerTime,
  });

  factory Answers.fromJson(Map<String, dynamic> srcJson) =>
      _$AnswersFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AnswersToJson(this);
}
