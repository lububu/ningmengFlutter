import 'package:json_annotation/json_annotation.dart'; 
  
part 'head_list_bean.g.dart';


@JsonSerializable()
  class HeadListBean extends Object {

  @JsonKey(name: 'heads')
  List<Heads>? heads;

  HeadListBean(this.heads,);

  factory HeadListBean.fromJson(Map<String, dynamic> srcJson) => _$HeadListBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$HeadListBeanToJson(this);

}

  
@JsonSerializable()
  class Heads extends Object {

  @JsonKey(name: 'imgs')
  List<String>? imgs;

  @JsonKey(name: 'name')
  String? name;

  /// 选中图片的下标，-1未选择、0第一张、1第二张
  int selectIndex = -1;

  Heads(this.imgs,this.name,{this.selectIndex = -1});

  factory Heads.fromJson(Map<String, dynamic> srcJson) => _$HeadsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$HeadsToJson(this);

}

  
