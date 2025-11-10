import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/questions_public_bean.dart';
  
part 'tacit_questions_complete_bean.g.dart';

@JsonSerializable()
  class TacitQuestionsCompleteBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'questions')
  List<QuestionsPublicBean>? questions;

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'answer_index')
  List<int>? answerIndex;

  @JsonKey(name: 'answer_time')
  String? answerTime;

  TacitQuestionsCompleteBean(this.id,this.status,this.userCode,this.questions,this.score,this.createTime,this.answerIndex,this.answerTime,);

  factory TacitQuestionsCompleteBean.fromJson(Map<String, dynamic> srcJson) => _$TacitQuestionsCompleteBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitQuestionsCompleteBeanToJson(this);

}

  
