import 'package:json_annotation/json_annotation.dart'; 
  
part 'meme_question_bean.g.dart';


@JsonSerializable()
  class MemeQuestionBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'audio')
  String? audio;

  @JsonKey(name: 'video')
  String? video;

  @JsonKey(name: 'answers')
  List<String>? answers;

  MemeQuestionBean(this.id,this.name,this.img,this.audio,this.video,this.answers,);

  factory MemeQuestionBean.fromJson(Map<String, dynamic> srcJson) => _$MemeQuestionBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MemeQuestionBeanToJson(this);

}

  
