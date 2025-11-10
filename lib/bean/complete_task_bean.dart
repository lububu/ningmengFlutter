import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'complete_task_bean.g.dart';


@JsonSerializable()
  class CompleteTaskBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  CompleteTaskBean(this.fish,this.awards,);

  factory CompleteTaskBean.fromJson(Map<String, dynamic> srcJson) => _$CompleteTaskBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CompleteTaskBeanToJson(this);

}

  
