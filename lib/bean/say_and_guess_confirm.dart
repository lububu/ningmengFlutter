import 'package:json_annotation/json_annotation.dart'; 
  
part 'say_and_guess_confirm.g.dart';


@JsonSerializable()
  class SayAndGuessConfirm extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'group_id')
  String groupId;

  SayAndGuessConfirm(this.id,this.groupId,);

  factory SayAndGuessConfirm.fromJson(Map<String, dynamic> srcJson) => _$SayAndGuessConfirmFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SayAndGuessConfirmToJson(this);

}

  
