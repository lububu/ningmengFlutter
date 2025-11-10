import 'package:json_annotation/json_annotation.dart'; 
  
part 'lllustrated_details_bean.g.dart';


@JsonSerializable()
  class LllustratedDetailsBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'furniture_ids')
  List<int>? furnitureIds;

  @JsonKey(name: 'furnitures')
  List<Furnitures>? furnitures;

  LllustratedDetailsBean(this.id,this.name,this.img,this.furnitureIds,this.furnitures,);

  factory LllustratedDetailsBean.fromJson(Map<String, dynamic> srcJson) => _$LllustratedDetailsBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LllustratedDetailsBeanToJson(this);

}

  
@JsonSerializable()
  class Furnitures extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'cateName')
  String? cateName;

  @JsonKey(name: 'parentCateName')
  String? parentCateName;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'pop_img')
  String? popImg;

  /// 稀有度（1-R,2-SR,3-SSR）
  @JsonKey(name: 'grade')
  int? grade;

  Furnitures(this.id,this.name,this.cateName,this.parentCateName,this.img,this.popImg,this.grade,);

  factory Furnitures.fromJson(Map<String, dynamic> srcJson) => _$FurnituresFromJson(srcJson);

  Map<String, dynamic> toJson() => _$FurnituresToJson(this);

}

  
