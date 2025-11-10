import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'lllustrated_award_bean.g.dart';


@JsonSerializable()
  class LllustratedAwardBean extends Object {

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  LllustratedAwardBean(this.awards,this.fish,this.stones,);

  factory LllustratedAwardBean.fromJson(Map<String, dynamic> srcJson) => _$LllustratedAwardBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LllustratedAwardBeanToJson(this);

}

  
