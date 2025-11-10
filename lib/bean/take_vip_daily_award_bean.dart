import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'take_vip_daily_award_bean.g.dart';


@JsonSerializable()
  class TakeVipDailyAwardBean extends Object {

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  TakeVipDailyAwardBean(this.awards,);

  factory TakeVipDailyAwardBean.fromJson(Map<String, dynamic> srcJson) => _$TakeVipDailyAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TakeVipDailyAwardBeanToJson(this);

}

  
