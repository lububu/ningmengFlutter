import 'package:json_annotation/json_annotation.dart'; 
  
part 'picture_question_submit_bean.g.dart';

@JsonSerializable()
  class PictureQuestionSubmitBean extends Object {

  int tacitPictureId;

  List<PictureQuestionSubmitItem>? answerList;

  PictureQuestionSubmitBean(this.tacitPictureId, this.answerList,);

  factory PictureQuestionSubmitBean.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionSubmitBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionSubmitBeanToJson(this);

}

@JsonSerializable()
  class PictureQuestionSubmitItem extends Object {

  List<String> answers;

  int answerIndex;

  bool showTip;

  PictureQuestionSubmitItem(this.answers,this.answerIndex,this.showTip);

  factory PictureQuestionSubmitItem.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionSubmitItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionSubmitItemToJson(this);

}

  
