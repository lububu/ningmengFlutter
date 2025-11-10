import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'list_award_bean.g.dart';


@JsonSerializable()
  class ListAwardBean extends Object {

  @JsonKey(name: 'items')
  List<ListAward>? items;

  ListAwardBean(this.items,);

  factory ListAwardBean.fromJson(Map<String, dynamic> srcJson) => _$ListAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListAwardBeanToJson(this);

}

  
@JsonSerializable()
  class ListAward extends Object {

  @JsonKey(name: 'rate')
  int? rate;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  ListAward(this.rate,this.awards,);

  factory ListAward.fromJson(Map<String, dynamic> srcJson) => _$ListAwardFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListAwardToJson(this);

}


  
