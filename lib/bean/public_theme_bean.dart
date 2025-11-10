import 'package:json_annotation/json_annotation.dart';

part 'public_theme_bean.g.dart';

@JsonSerializable()
class PublicThemeBean extends Object {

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

  PublicThemeBean(this.id,this.name,this.ticketImg,this.ticketName,this.ticketIntro,);

  factory PublicThemeBean.fromJson(Map<String, dynamic> srcJson) => _$PublicThemeBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PublicThemeBeanToJson(this);

}

  
