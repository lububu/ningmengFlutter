import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/questions_public_bean.dart';
  
part 'tacit_questions_bean.g.dart';


@JsonSerializable()
  class TacitQuestionsBean extends Object {

  @JsonKey(name: 'items')
  List<TacitQuestionsItem>? items;

  TacitQuestionsBean(this.items,);

  factory TacitQuestionsBean.fromJson(Map<String, dynamic> srcJson) => _$TacitQuestionsBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitQuestionsBeanToJson(this);

}

  
@JsonSerializable()
  class TacitQuestionsItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'group_id')
  int? groupId;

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

  TacitQuestionsItem(this.id,this.status,this.groupId,this.userCode,this.questions,this.score,this.createTime,this.answerIndex,this.answerTime,);

  factory TacitQuestionsItem.fromJson(Map<String, dynamic> srcJson) => _$TacitQuestionsItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitQuestionsItemToJson(this);

}


  
