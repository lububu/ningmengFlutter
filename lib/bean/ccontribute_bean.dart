import 'package:json_annotation/json_annotation.dart'; 
  
part 'ccontribute_bean.g.dart';


@JsonSerializable()
  class CcontributeBean extends Object {

  @JsonKey(name: 'items')
  List<Items>? items;

  CcontributeBean(this.items,);

  factory CcontributeBean.fromJson(Map<String, dynamic> srcJson) => _$CcontributeBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CcontributeBeanToJson(this);

}

  
@JsonSerializable()
  class Items extends Object {

  @JsonKey(name: 'user_code')
  String? userCode;

  @JsonKey(name: 'make_fish')
  int? makeFish;

  @JsonKey(name: 'spend_fish')
  int? spendFish;

  @JsonKey(name: 'yoke')
  int? yoke;

  @JsonKey(name: 'inviter')
  bool? inviter;

  Items(this.userCode,this.makeFish,this.spendFish,this.yoke,this.inviter,);

  factory Items.fromJson(Map<String, dynamic> srcJson) => _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

}

  
