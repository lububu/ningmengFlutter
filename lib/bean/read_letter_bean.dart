import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'read_letter_bean.g.dart';


@JsonSerializable()
  class ReadLetterBean extends Object {

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  ReadLetterBean(this.fish,this.awards,);

  factory ReadLetterBean.fromJson(Map<String, dynamic> srcJson) => _$ReadLetterBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ReadLetterBeanToJson(this);

}


  
