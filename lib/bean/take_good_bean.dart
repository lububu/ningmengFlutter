import 'package:json_annotation/json_annotation.dart'; 
  
part 'take_good_bean.g.dart';


@JsonSerializable()
  class TakeGoodBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  TakeGoodBean(this.fish,this.stones,);

  factory TakeGoodBean.fromJson(Map<String, dynamic> srcJson) => _$TakeGoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeGoodBeanToJson(this);

}

  
