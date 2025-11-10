import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/bean/user_bean.dart';
  
part 'break_off_info.g.dart';


@JsonSerializable()
  class BreakOffInfo extends Object {

  @JsonKey(name: 'mika')
  MikaBean mika;

  @JsonKey(name: 'user')
  UserBean user;

  @JsonKey(name: 'other_user')
  OtherInfo otherUser;

  BreakOffInfo(this.mika,this.user,this.otherUser,);

  factory BreakOffInfo.fromJson(Map<String, dynamic> srcJson) => _$BreakOffInfoFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BreakOffInfoToJson(this);

}



  
