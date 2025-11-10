import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'exchange_bean.g.dart';

@JsonSerializable()
  class ExchangeBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  ExchangeBean(this.fish,this.awards,);

  factory ExchangeBean.fromJson(Map<String, dynamic> srcJson) => _$ExchangeBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ExchangeBeanToJson(this);

}

  
