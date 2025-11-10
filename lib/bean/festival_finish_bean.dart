import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'festival_finish_bean.g.dart';


@JsonSerializable()
  class FestivalFinishBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  FestivalFinishBean(this.fish,this.awards,);

  factory FestivalFinishBean.fromJson(Map<String, dynamic> srcJson) => _$FestivalFinishBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$FestivalFinishBeanToJson(this);

}


  
