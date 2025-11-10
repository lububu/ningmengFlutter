import 'package:json_annotation/json_annotation.dart'; 
  
part 'image_check_result.g.dart';


@JsonSerializable()
  class ImageCheckResult extends Object {

  @JsonKey(name: 'img')
  String? img;

  ImageCheckResult(this.img,);

  factory ImageCheckResult.fromJson(Map<String, dynamic> srcJson) => _$ImageCheckResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ImageCheckResultToJson(this);

}

  
