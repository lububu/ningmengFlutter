import 'package:json_annotation/json_annotation.dart'; 
  
part 'update_custom_head_bean.g.dart';


@JsonSerializable()
  class UpdateCustomHeadBean extends Object {

  @JsonKey(name: 'url')
  String? url;

  UpdateCustomHeadBean(this.url,);

  factory UpdateCustomHeadBean.fromJson(Map<String, dynamic> srcJson) => _$UpdateCustomHeadBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$UpdateCustomHeadBeanToJson(this);

}

  
