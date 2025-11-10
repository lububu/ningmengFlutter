import 'package:json_annotation/json_annotation.dart';

part 'mutual_mika_bean.g.dart';


@JsonSerializable()
class MutualMikaBean extends Object {

  @JsonKey(name: 'items')
  List<Items>? items;

  MutualMikaBean(this.items,);

  factory MutualMikaBean.fromJson(Map<String, dynamic> srcJson) => _$MutualMikaBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MutualMikaBeanToJson(this);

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

  @JsonKey(name: 'name')
  String? name;

  Items(this.userCode,this.makeFish,this.spendFish,this.yoke,this.inviter,this.name,);

  factory Items.fromJson(Map<String, dynamic> srcJson) => _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

}

  
