import 'package:json_annotation/json_annotation.dart'; 
  
part 'version_bean.g.dart';


@JsonSerializable()
  class VersionBean extends Object {

  @JsonKey(name: 'isForce')
  int? isForce;

  @JsonKey(name: 'url')
  String? url;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'version')
  int? version;

  @JsonKey(name: 'name')
  String? name;

  VersionBean(this.isForce,this.url,this.description,this.version,this.name,);

  factory VersionBean.fromJson(Map<String, dynamic> srcJson) => _$VersionBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$VersionBeanToJson(this);

}

  
