import 'package:json_annotation/json_annotation.dart'; 
  
part 'tacit_picture_hint_bean.g.dart';


@JsonSerializable()
  class TacitPictureHintBean extends Object {

  @JsonKey(name: 'tacitPictureId')
  int? tacitPictureId;

  @JsonKey(name: 'mikaTip')
  String? mikaTip;

  @JsonKey(name: 'fish')
  int? fish;

  TacitPictureHintBean(this.tacitPictureId,this.mikaTip,this.fish,);

  factory TacitPictureHintBean.fromJson(Map<String, dynamic> srcJson) => _$TacitPictureHintBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureHintBeanToJson(this);

}

  
