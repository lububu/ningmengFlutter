import 'package:json_annotation/json_annotation.dart'; 
  
part 'modify_bean.g.dart';

@JsonSerializable()
  class ModifyBean extends Object {

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'keywords')
  List<String>? keywords;

  ModifyBean(this.status,this.keywords,);

  factory ModifyBean.fromJson(Map<String, dynamic> srcJson) => _$ModifyBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ModifyBeanToJson(this);

}

  
