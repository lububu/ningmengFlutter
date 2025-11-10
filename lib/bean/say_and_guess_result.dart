import 'package:json_annotation/json_annotation.dart'; 
  
part 'say_and_guess_result.g.dart';


@JsonSerializable()
  class SayAndGuessResult extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'img')
  String img;

  @JsonKey(name: 'video')
  String video;

  SayAndGuessResult(this.id,this.img,this.video,);

  factory SayAndGuessResult.fromJson(Map<String, dynamic> srcJson) => _$SayAndGuessResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SayAndGuessResultToJson(this);

}

  
