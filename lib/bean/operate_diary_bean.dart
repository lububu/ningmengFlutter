import 'package:json_annotation/json_annotation.dart'; 
  
part 'operate_diary_bean.g.dart';


@JsonSerializable()
  class OperateDiaryBean extends Object {

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'keywords')
  List<String>? keywords;

  OperateDiaryBean(this.status,this.keywords,);

  factory OperateDiaryBean.fromJson(Map<String, dynamic> srcJson) => _$OperateDiaryBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OperateDiaryBeanToJson(this);

}

  
