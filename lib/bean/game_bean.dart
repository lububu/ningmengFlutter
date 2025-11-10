import 'package:json_annotation/json_annotation.dart'; 
  
part 'game_bean.g.dart';

@JsonSerializable()
  class GameBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'question')
  String? question;

  @JsonKey(name: 'answer')
  String? answer;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'answer_video')
  String? answerVideo;

  @JsonKey(name: 'tip')
  String? tip;

  @JsonKey(name: 'mika_tip')
  String? mikaTip;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'is_multiple')
  bool? isMultiple;

  @JsonKey(name: 'right_choise')
  bool? rightChoise;

  /// 回答次数
  int answerNum = 0;

  /// 是否获取过提示
  bool isGetHint = false;

  GameBean(this.id,this.question,this.answer,this.type,this.img,this.answerVideo,this.tip,this.mikaTip,this.sort,this.isMultiple,this.rightChoise,{this.answerNum = 0, this.isGetHint = false});

  factory GameBean.fromJson(Map<String, dynamic> srcJson) => _$GameBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GameBeanToJson(this);

}

  
