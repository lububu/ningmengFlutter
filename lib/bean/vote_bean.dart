import 'package:json_annotation/json_annotation.dart'; 
  
part 'vote_bean.g.dart';


@JsonSerializable()
  class VoteBean extends Object {

  @JsonKey(name: 'vote_count')
  int? voteCount;

  @JsonKey(name: 'today_count')
  int? todayCount;

  @JsonKey(name: 'limit_count')
  int? limitCount;

  @JsonKey(name: 'taken_award_ids')
  List<int>? takenAwardIds;

  VoteBean(this.voteCount,this.todayCount,this.limitCount,this.takenAwardIds,);

  factory VoteBean.fromJson(Map<String, dynamic> srcJson) => _$VoteBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$VoteBeanToJson(this);

}

  
