import 'package:json_annotation/json_annotation.dart'; 
  
part 'version_up_bean.g.dart';

@JsonSerializable()
  class VersionUpBean extends Object {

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

  VersionUpBean(this.isForce,this.url,this.description,this.version,this.name,);

  factory VersionUpBean.fromJson(Map<String, dynamic> srcJson) => _$VersionUpBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$VersionUpBeanToJson(this);

}

  
