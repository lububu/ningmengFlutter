import 'package:json_annotation/json_annotation.dart'; 
  
part 'theme_activity_join_result.g.dart';


@JsonSerializable()
  class ThemeActivityJoinResult extends Object {

  @JsonKey(name: 'img')
  String img;

  @JsonKey(name: 'decoration')
  String decoration;

  ThemeActivityJoinResult(this.img,this.decoration,);

  factory ThemeActivityJoinResult.fromJson(Map<String, dynamic> srcJson) => _$ThemeActivityJoinResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ThemeActivityJoinResultToJson(this);

}

  
