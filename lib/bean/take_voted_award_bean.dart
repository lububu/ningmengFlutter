import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'take_voted_award_bean.g.dart';


@JsonSerializable()
  class TakeVotedAwardBean extends Object {

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'ad_coupon')
  int? adCoupon;

  TakeVotedAwardBean(this.awards,this.fish,this.stones,this.adCoupon,);

  factory TakeVotedAwardBean.fromJson(Map<String, dynamic> srcJson) => _$TakeVotedAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeVotedAwardBeanToJson(this);

}

  
