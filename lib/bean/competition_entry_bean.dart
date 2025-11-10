import 'package:json_annotation/json_annotation.dart'; 
  
part 'competition_entry_bean.g.dart';


@JsonSerializable()
  class CompetitionEntryBean extends Object {

  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'items')
  List<CompetitionEntryItem>? items;

  CompetitionEntryBean(this.total, this.items,);

  factory CompetitionEntryBean.fromJson(Map<String, dynamic> srcJson) => _$CompetitionEntryBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CompetitionEntryBeanToJson(this);

}

  
@JsonSerializable()
  class CompetitionEntryItem extends Object {

  @JsonKey(name: 'activity_id')
  int? activityId;

  @JsonKey(name: 'activity_name')
  String? activityName;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'user_name')
  String? userName;

  @JsonKey(name: 'vote_count')
  int? voteCount;

  @JsonKey(name: 'head')
  String? head;

  CompetitionEntryItem(this.activityId,this.activityName,this.img,this.userName,this.voteCount,this.head);

  factory CompetitionEntryItem.fromJson(Map<String, dynamic> srcJson) => _$CompetitionEntryItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CompetitionEntryItemToJson(this);

}

  
