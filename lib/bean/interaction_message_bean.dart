import 'package:json_annotation/json_annotation.dart'; 
  
part 'interaction_message_bean.g.dart';


@JsonSerializable()
  class InteractionMessageBean extends Object {

  @JsonKey(name: 'items')
  List<InteractionMessageItem>? items;

  InteractionMessageBean(this.items,);

  factory InteractionMessageBean.fromJson(Map<String, dynamic> srcJson) => _$InteractionMessageBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$InteractionMessageBeanToJson(this);

}

  
@JsonSerializable()
  class InteractionMessageItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'data_id')
  int? dataId;

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'title')
  String? title;

  InteractionMessageItem(this.id,this.type,this.dataId,this.createTime,this.title,);

  factory InteractionMessageItem.fromJson(Map<String, dynamic> srcJson) => _$InteractionMessageItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$InteractionMessageItemToJson(this);

}

  
