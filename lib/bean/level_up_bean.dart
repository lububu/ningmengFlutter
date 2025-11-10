import 'package:json_annotation/json_annotation.dart';

import '../view/main/bean/store_data.dart';
  
part 'level_up_bean.g.dart';


@JsonSerializable()
  class LevelUpBean extends Object {

  @JsonKey(name: 'items')
  List<LevelUpItem>? items;

  LevelUpBean(this.items,);

  factory LevelUpBean.fromJson(Map<String, dynamic> srcJson) => _$LevelUpBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LevelUpBeanToJson(this);

}

  
@JsonSerializable()
  class LevelUpItem extends Object {

  @JsonKey(name: 'room')
  int? room;

  @JsonKey(name: 'level')
  int? level;

  @JsonKey(name: 'yoke')
  int? yoke;

  @JsonKey(name: 'awards')
  List<LevelUpAwards>? awards;

  @JsonKey(name: 'furniture')
  List<LevelUpFurniture>? furniture;

  LevelUpItem(this.room,this.level,this.yoke,this.awards,this.furniture,);

  factory LevelUpItem.fromJson(Map<String, dynamic> srcJson) => _$LevelUpItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LevelUpItemToJson(this);

}

  
@JsonSerializable()
  class LevelUpAwards extends Object {

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'dataId')
  int? dataId;

  @JsonKey(name: 'furniture')
  LevelUpAwardFurniture? furniture;

  LevelUpAwards(this.type,this.count,this.dataId,this.furniture);

  factory LevelUpAwards.fromJson(Map<String, dynamic> srcJson) => _$LevelUpAwardsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LevelUpAwardsToJson(this);

}

@JsonSerializable()
class LevelUpAwardFurniture extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  LevelUpAwardFurniture(this.id,this.name,this.img,);

  factory LevelUpAwardFurniture.fromJson(Map<String, dynamic> srcJson) => _$LevelUpAwardFurnitureFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LevelUpAwardFurnitureToJson(this);

}

@JsonSerializable()
class LevelUpFurniture extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'pop_img')
  String? popImg;

  @JsonKey(name: 'cate')
  Cates? cate;

  LevelUpFurniture(this.id,this.name,this.img,this.popImg,this.cate,);

  factory LevelUpFurniture.fromJson(Map<String, dynamic> srcJson) => _$LevelUpFurnitureFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LevelUpFurnitureToJson(this);

}

  
