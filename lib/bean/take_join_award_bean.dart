import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'take_join_award_bean.g.dart';


@JsonSerializable()
  class TakeJoinAwardBean extends Object {

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'ad_coupon')
  int? adCoupon;

  TakeJoinAwardBean(this.awards,this.fish,this.stones,this.adCoupon,);

  factory TakeJoinAwardBean.fromJson(Map<String, dynamic> srcJson) => _$TakeJoinAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeJoinAwardBeanToJson(this);

}

  
