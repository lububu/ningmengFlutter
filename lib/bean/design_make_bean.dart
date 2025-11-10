import 'package:json_annotation/json_annotation.dart';

import 'design_detail_bean.dart';
  
part 'design_make_bean.g.dart';


@JsonSerializable()
  class DesignMakeBean extends Object {

  @JsonKey(name: 'items')
  List<DesignMakeItem>? items;

  @JsonKey(name: 'theme_activity_user')
  ThemeActivityUser? themeActivityUser;

  DesignMakeBean(this.items,this.themeActivityUser,);

  factory DesignMakeBean.fromJson(Map<String, dynamic> srcJson) => _$DesignMakeBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DesignMakeBeanToJson(this);

}

  
@JsonSerializable()
  class DesignMakeItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'grade')
  int? grade;

  @JsonKey(name: 'pop_img')
  String? popImg;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'cate_id')
  int? cateId;

  @JsonKey(name: 'cate')
  Cate? cate;

  DesignMakeItem(this.id,this.name,this.img,this.grade,this.popImg,this.fish,this.cateId,this.cate,);

  factory DesignMakeItem.fromJson(Map<String, dynamic> srcJson) => _$DesignMakeItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DesignMakeItemToJson(this);

}

@JsonSerializable()
class Cate extends Object {
  @JsonKey(name: 'parent_cate_id')
  int? parentCateId;

  @JsonKey(name: 'parent_cate_name')
  String? parentCateName;

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  Cate(this.parentCateId,this.parentCateName,this.id,this.name);

  factory Cate.fromJson(Map<String, dynamic> srcJson) =>
      _$CateFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CateToJson(this);
}

  
