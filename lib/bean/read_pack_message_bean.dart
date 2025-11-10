import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'read_pack_message_bean.g.dart';


@JsonSerializable()
  class ReadPackMessageBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  ReadPackMessageBean(this.fish,this.awards,);

  factory ReadPackMessageBean.fromJson(Map<String, dynamic> srcJson) => _$ReadPackMessageBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ReadPackMessageBeanToJson(this);

}

  
