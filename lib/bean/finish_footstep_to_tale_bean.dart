import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'finish_footstep_to_tale_bean.g.dart';


@JsonSerializable()
  class FinishFootstepToTaleBean extends Object {

  @JsonKey(name: 'capital')
  Capital? capital;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  FinishFootstepToTaleBean(this.capital,this.awards,);

  factory FinishFootstepToTaleBean.fromJson(Map<String, dynamic> srcJson) => _$FinishFootstepToTaleBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$FinishFootstepToTaleBeanToJson(this);

}

  
@JsonSerializable()
  class Capital extends Object {

  @JsonKey(name: 'fish')
  int fish;

  @JsonKey(name: 'stones')
  int stones;

  Capital(this.fish,this.stones,);

  factory Capital.fromJson(Map<String, dynamic> srcJson) => _$CapitalFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CapitalToJson(this);

}

