import 'package:json_annotation/json_annotation.dart'; 
  
part 'current_activity_bean.g.dart';


@JsonSerializable()
  class CurrentActivityBean extends Object {

  @JsonKey(name: 'design')
  CurrentActivityItem? design;

  @JsonKey(name: 'join')
  CurrentActivityItem? join;

  @JsonKey(name: 'vote')
  CurrentActivityItem? vote;

  CurrentActivityBean(this.design,this.join,this.vote,);

  factory CurrentActivityBean.fromJson(Map<String, dynamic> srcJson) => _$CurrentActivityBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CurrentActivityBeanToJson(this);

}

  
@JsonSerializable()
  class CurrentActivityItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  bool? isShowNew = false;

  String? title = '';

  CurrentActivityItem(this.id,this.name,this.img,{this.isShowNew = false, this.title = ''});

  factory CurrentActivityItem.fromJson(Map<String, dynamic> srcJson) => _$CurrentActivityItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CurrentActivityItemToJson(this);

}



  
