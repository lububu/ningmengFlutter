import 'package:json_annotation/json_annotation.dart'; 
  
part 'make_list_bean.g.dart';


@JsonSerializable()
  class MakeListBean extends Object {

  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'items')
  List<MakeListItem>? items;

  MakeListBean(this.items,);

  factory MakeListBean.fromJson(Map<String, dynamic> srcJson) => _$MakeListBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MakeListBeanToJson(this);

}

  
@JsonSerializable()
  class MakeListItem extends Object {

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

  @JsonKey(name: 'create_time')
  int? createTime;

  MakeListItem(this.id,this.name,this.img,this.grade,this.popImg,this.createTime,);

  factory MakeListItem.fromJson(Map<String, dynamic> srcJson) => _$MakeListItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MakeListItemToJson(this);

}

  
