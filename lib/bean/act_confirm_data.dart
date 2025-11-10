import 'package:json_annotation/json_annotation.dart'; 
  
part 'act_confirm_data.g.dart';


@JsonSerializable()
  class ActConfirmData extends Object {

  @JsonKey(name: 'id')
  int id;

  ActConfirmData(this.id,);

  factory ActConfirmData.fromJson(Map<String, dynamic> srcJson) => _$ActConfirmDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActConfirmDataToJson(this);

}

  
