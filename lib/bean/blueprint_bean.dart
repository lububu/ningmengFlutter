import 'package:json_annotation/json_annotation.dart'; 
  
part 'blueprint_bean.g.dart';


@JsonSerializable()
  class BlueprintBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'ticket_img')
  String? ticketImg;

  @JsonKey(name: 'ticket_name')
  String? ticketName;

  @JsonKey(name: 'ticket_intro')
  String? ticketIntro;

  BlueprintBean(this.id,this.name,this.ticketImg,this.ticketName,this.ticketIntro,);

  factory BlueprintBean.fromJson(Map<String, dynamic> srcJson) => _$BlueprintBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BlueprintBeanToJson(this);

}

  
