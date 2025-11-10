import 'package:json_annotation/json_annotation.dart'; 
  
part 'stone_store_bean.g.dart';


@JsonSerializable()
  class StoneStoreBean extends Object {

  @JsonKey(name: 'items')
  List<Items>? items;

  StoneStoreBean(this.items,);

  factory StoneStoreBean.fromJson(Map<String, dynamic> srcJson) => _$StoneStoreBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$StoneStoreBeanToJson(this);

}

  
@JsonSerializable()
  class Items extends Object {

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'stone')
  int? stone;

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'desc')
  String? desc;

  Items(this.createTime,this.stone,this.userCode,this.desc,);

  factory Items.fromJson(Map<String, dynamic> srcJson) => _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

}

  
