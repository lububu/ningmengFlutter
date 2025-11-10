import 'package:json_annotation/json_annotation.dart'; 
  
part 'lllustrated_bean.g.dart';


@JsonSerializable()
  class LllustratedBean extends Object {

  @JsonKey(name: 'items')
  List<LllustratedItem>? items;

  @JsonKey(name: 'obtained_ids')
  List<int>? obtainedIds;

  LllustratedBean(this.items,this.obtainedIds);

  factory LllustratedBean.fromJson(Map<String, dynamic> srcJson) => _$LllustratedBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LllustratedBeanToJson(this);

}

  
@JsonSerializable()
  class LllustratedItem extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'img')
  String img;

  @JsonKey(name: 'furniture_ids')
  List<int> furnitureIds;

  @JsonKey(name: 'sort')
  int sort;

  @JsonKey(name: 'display')
  bool display;

  LllustratedItem(this.id,this.name,this.img,this.furnitureIds,this.sort,this.display);

  factory LllustratedItem.fromJson(Map<String, dynamic> srcJson) => _$LllustratedItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LllustratedItemToJson(this);

}


  
