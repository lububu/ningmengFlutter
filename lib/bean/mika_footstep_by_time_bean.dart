import 'package:json_annotation/json_annotation.dart'; 
  
part 'mika_footstep_by_time_bean.g.dart';


@JsonSerializable()
  class MikaFootstepByTimeBean extends Object {

  @JsonKey(name: 'items')
  List<MikaFootstepByTimeItem>? items;

  MikaFootstepByTimeBean(this.items,);

  factory MikaFootstepByTimeBean.fromJson(Map<String, dynamic> srcJson) => _$MikaFootstepByTimeBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFootstepByTimeBeanToJson(this);

}

  
@JsonSerializable()
  class MikaFootstepByTimeItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  MikaFootstepByTimeItem(this.id,this.name,this.img,);

  factory MikaFootstepByTimeItem.fromJson(Map<String, dynamic> srcJson) => _$MikaFootstepByTimeItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFootstepByTimeItemToJson(this);

}

  
