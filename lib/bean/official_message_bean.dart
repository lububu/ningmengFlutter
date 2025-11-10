import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'official_message_bean.g.dart';

@JsonSerializable()
  class OfficialMessageBean extends Object {

  @JsonKey(name: 'user_letter_ids')
  List<int>? userLetterIds;

  @JsonKey(name: 'items')
  List<OfficialMessageItem>? items;

  OfficialMessageBean(this.userLetterIds,this.items,);

  factory OfficialMessageBean.fromJson(Map<String, dynamic> srcJson) => _$OfficialMessageBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OfficialMessageBeanToJson(this);

}

  
@JsonSerializable()
  class OfficialMessageItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'create_time')
  String?createTime;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'shareable')
  bool? shareable;

  @JsonKey(name: 'awards')
  List<Awards> awards;

  bool? isNotRead;

  OfficialMessageItem(this.id,this.type,this.name,this.createTime,this.content,this.shareable,this.awards, {this.isNotRead = false});

  factory OfficialMessageItem.fromJson(Map<String, dynamic> srcJson) => _$OfficialMessageItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OfficialMessageItemToJson(this);

}


  
