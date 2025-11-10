import 'package:json_annotation/json_annotation.dart'; 
  
part 'take_stone_good_bean.g.dart';


@JsonSerializable()
  class TakeStoneGoodBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  TakeStoneGoodBean(this.fish,);

  factory TakeStoneGoodBean.fromJson(Map<String, dynamic> srcJson) => _$TakeStoneGoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeStoneGoodBeanToJson(this);

}

  
