import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'roulette_lottery_bean.g.dart';


@JsonSerializable()
  class RouletteLotteryBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  RouletteLotteryBean(this.fish,this.stones,this.awards,);

  factory RouletteLotteryBean.fromJson(Map<String, dynamic> srcJson) => _$RouletteLotteryBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RouletteLotteryBeanToJson(this);

}


  
