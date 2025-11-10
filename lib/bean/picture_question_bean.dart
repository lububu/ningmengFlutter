import 'package:json_annotation/json_annotation.dart'; 
  
part 'picture_question_bean.g.dart';


@JsonSerializable()
  class PictureQuestionBean extends Object {

  @JsonKey(name: 'items')
  List<PictureQuestionItems>? items;

  PictureQuestionBean(this.items,);

  factory PictureQuestionBean.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionBeanToJson(this);

}

  
@JsonSerializable()
  class PictureQuestionItems extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'tip')
  String? tip;

  @JsonKey(name: 'mika_tip')
  String? mikaTip;

  @JsonKey(name: 'fish')
  int? fish;

  bool? isSelect = false;

  bool? isUp = false;

  PictureQuestionItems(this.id,this.question,this.title,this.tip,this.mikaTip,this.fish,{this.isSelect = false, this.isUp = false});

  factory PictureQuestionItems.fromJson(Map<String, dynamic> srcJson) => _$PictureQuestionItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PictureQuestionItemsToJson(this);

}

  
