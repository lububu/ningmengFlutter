import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'page_pack_messages_bean.g.dart';


@JsonSerializable()
  class PagePackMessagesBean extends Object {

  @JsonKey(name: 'items')
  List<PagePackMessagesItem>? items;

  PagePackMessagesBean(this.items,);

  factory PagePackMessagesBean.fromJson(Map<String, dynamic> srcJson) => _$PagePackMessagesBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PagePackMessagesBeanToJson(this);

}

  
@JsonSerializable()
  class PagePackMessagesItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'create_time')
  int? createTime;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'has_taken')
  bool? hasTaken;

  PagePackMessagesItem(this.id,this.type,this.createTime,this.title,this.content,this.img, this.awards,this.hasTaken,);

  factory PagePackMessagesItem.fromJson(Map<String, dynamic> srcJson) => _$PagePackMessagesItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PagePackMessagesItemToJson(this);

}

  
