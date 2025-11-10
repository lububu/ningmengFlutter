import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'take_regard_activity_award_bean.g.dart';


@JsonSerializable()
  class TakeRegardActivityAwardBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  TakeRegardActivityAwardBean(this.fish,this.awards,);

  factory TakeRegardActivityAwardBean.fromJson(Map<String, dynamic> srcJson) => _$TakeRegardActivityAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeRegardActivityAwardBeanToJson(this);

}

  
