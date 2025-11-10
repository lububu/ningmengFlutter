import 'package:json_annotation/json_annotation.dart'; 
  
part 'exchange_fish_good_bean.g.dart';


@JsonSerializable()
  class ExchangeFishGoodBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stone')
  int? stone;

  ExchangeFishGoodBean(this.fish,this.stone,);

  factory ExchangeFishGoodBean.fromJson(Map<String, dynamic> srcJson) => _$ExchangeFishGoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ExchangeFishGoodBeanToJson(this);

}

  
