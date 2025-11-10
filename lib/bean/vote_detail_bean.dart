import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/public_activity_bean.dart';
import 'package:mika/bean/public_theme_bean.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'vote_detail_bean.g.dart';


@JsonSerializable()
  class VoteDetailBean extends Object {

  @JsonKey(name: 'activity')
  PublicActivityBean? activity;

  @JsonKey(name: 'theme')
  PublicThemeBean? theme;

  @JsonKey(name: 'champion')
  Champion? champion;

  @JsonKey(name: 'vote_awards')
  List<Vote_awards>? voteAwards;

  @JsonKey(name: 'vote_user')
  Vote_user? voteUser;

  VoteDetailBean(this.activity,this.theme,this.champion,this.voteAwards,this.voteUser,);

  factory VoteDetailBean.fromJson(Map<String, dynamic> srcJson) => _$VoteDetailBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$VoteDetailBeanToJson(this);

}
  
@JsonSerializable()
  class Champion extends Object {

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'vote_count')
  int? voteCount;

  @JsonKey(name: 'user_name')
  String? userName;

  Champion(this.img,this.voteCount,this.userName,);

  factory Champion.fromJson(Map<String, dynamic> srcJson) => _$ChampionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ChampionToJson(this);

}

  
@JsonSerializable()
  class Vote_awards extends Object {

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  Vote_awards(this.count,this.id,this.awards,);

  factory Vote_awards.fromJson(Map<String, dynamic> srcJson) => _$Vote_awardsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$Vote_awardsToJson(this);

}

  
@JsonSerializable()
  class Vote_user extends Object {

  @JsonKey(name: 'vote_count')
  int? voteCount;

  @JsonKey(name: 'today_count')
  int? todayCount;

  @JsonKey(name: 'limit_count')
  int? limitCount;

  @JsonKey(name: 'taken_award_ids')
  List<int>? takenAwardIds;

  Vote_user(this.voteCount,this.todayCount,this.limitCount,this.takenAwardIds,);

  factory Vote_user.fromJson(Map<String, dynamic> srcJson) => _$Vote_userFromJson(srcJson);

  Map<String, dynamic> toJson() => _$Vote_userToJson(this);

}

  
