import 'package:json_annotation/json_annotation.dart'; 
  
part 'diamond_to_fish_bean.g.dart';


@JsonSerializable()
  class DiamondToFishBean extends Object {

  @JsonKey(name: 'items')
  List<DiamondToFishItem> items;

  DiamondToFishBean(this.items,);

  factory DiamondToFishBean.fromJson(Map<String, dynamic> srcJson) => _$DiamondToFishBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondToFishBeanToJson(this);

}

  
@JsonSerializable()
  class DiamondToFishItem extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'fish')
  int fish;

  @JsonKey(name: 'stone')
  int stone;

  @JsonKey(name: 'sort')
  int sort;

  @JsonKey(name: 'display')
  bool display;

  @JsonKey(name: 'img')
  String img;

  DiamondToFishItem(this.id,this.fish,this.stone,this.sort,this.display,this.img);

  factory DiamondToFishItem.fromJson(Map<String, dynamic> srcJson) => _$DiamondToFishItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondToFishItemToJson(this);

}

  
