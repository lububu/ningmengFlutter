import 'package:json_annotation/json_annotation.dart'; 
  
part 'list_work_bean.g.dart';


@JsonSerializable()
  class ListWorkBean extends Object {

  @JsonKey(name: 'items')
  List<ListWorkItem>? items;

  ListWorkBean(this.items,);

  factory ListWorkBean.fromJson(Map<String, dynamic> srcJson) => _$ListWorkBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListWorkBeanToJson(this);

}

  
@JsonSerializable()
  class ListWorkItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'vote_count')
  int? voteCount;

  @JsonKey(name: 'user_name')
  String? userName;

  ListWorkItem(this.id,this.img,this.voteCount,this.userName,);

  factory ListWorkItem.fromJson(Map<String, dynamic> srcJson) => _$ListWorkItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListWorkItemToJson(this);

}

  
