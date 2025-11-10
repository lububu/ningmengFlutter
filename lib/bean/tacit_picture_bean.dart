import 'package:json_annotation/json_annotation.dart'; 
  
part 'tacit_picture_bean.g.dart';


@JsonSerializable()
  class TacitPictureBean extends Object {

  @JsonKey(name: 'items')
  List<TacitPictureItems>? items;

  TacitPictureBean(this.items,);

  factory TacitPictureBean.fromJson(Map<String, dynamic> srcJson) => _$TacitPictureBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureBeanToJson(this);

}

  
@JsonSerializable()
  class TacitPictureItems extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'create_time')
  String? createTime;

  TacitPictureItems(this.id,this.status,this.score,this.userCode,this.createTime,);

  factory TacitPictureItems.fromJson(Map<String, dynamic> srcJson) => _$TacitPictureItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPictureItemsToJson(this);

}

  
