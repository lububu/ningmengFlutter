import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/public_activity_bean.dart';
import 'package:mika/bean/public_theme_bean.dart';
  
part 'join_detail_bean.g.dart';


@JsonSerializable()
  class JoinDetailBean extends Object {

  @JsonKey(name: 'activity')
  PublicActivityBean? activity;

  @JsonKey(name: 'theme')
  PublicThemeBean? theme;

  @JsonKey(name: 'joinUser')
  JoinUser? joinUser;

  @JsonKey(name: 'last_activity')
  Last_activity? lastActivity;

  @JsonKey(name: 'lastJoinUser')
  LastJoinUser? lastJoinUser;

  JoinDetailBean(this.activity,this.theme,this.joinUser,this.lastActivity,this.lastJoinUser,);

  factory JoinDetailBean.fromJson(Map<String, dynamic> srcJson) => _$JoinDetailBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$JoinDetailBeanToJson(this);

}

  
@JsonSerializable()
  class JoinUser extends Object {

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'decoration')
  String? decoration;

  JoinUser(this.img,this.decoration,);

  factory JoinUser.fromJson(Map<String, dynamic> srcJson) => _$JoinUserFromJson(srcJson);

  Map<String, dynamic> toJson() => _$JoinUserToJson(this);

}

  
@JsonSerializable()
  class Last_activity extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'start_time')
  int? startTime;

  @JsonKey(name: 'end_time')
  int? endTime;

  Last_activity(this.id,this.name,this.img,this.startTime, this.endTime,);

  factory Last_activity.fromJson(Map<String, dynamic> srcJson) => _$Last_activityFromJson(srcJson);

  Map<String, dynamic> toJson() => _$Last_activityToJson(this);

}

  
@JsonSerializable()
  class LastJoinUser extends Object {

  @JsonKey(name: 'has_taken')
  bool? hasTaken;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'rate')
  double? rate;

  LastJoinUser(this.hasTaken,this.status,this.rate,);

  factory LastJoinUser.fromJson(Map<String, dynamic> srcJson) => _$LastJoinUserFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LastJoinUserToJson(this);

}

  
