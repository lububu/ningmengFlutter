import 'package:json_annotation/json_annotation.dart'; 
  
part 'picture_question_set_bean.g.dart';


@JsonSerializable()
  class PictureQuestionSetBean extends Object {

  bool isSolicited;

  List<PictureQuestionSetItem>? questions;

  PictureQuestionSetBean(this.isSolicited, this.questions,);

  factory PictureQuestionSetBean.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionSetBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionSetBeanToJson(this);

}

@JsonSerializable()
  class PictureQuestionSetItem extends Object {

  int id;

  String question;

  bool isCustom;

  String tip;

  int fish;

  String track;

  String title;

  PictureQuestionSetItem(this.id,this.question, this.isCustom, this.tip,this.fish,this.title,this.track);

  factory PictureQuestionSetItem.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionSetItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionSetItemToJson(this);

}

  
