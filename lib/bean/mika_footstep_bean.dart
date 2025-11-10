import 'package:json_annotation/json_annotation.dart'; 
  
part 'mika_footstep_bean.g.dart';


@JsonSerializable()
  class MikaFootstepBean extends Object {

  @JsonKey(name: 'items')
  List<MikaFootstepItems>? items;

  @JsonKey(name: 'totalNumber')
  int? totalNumber;

  MikaFootstepBean(this.items,this.totalNumber);

  factory MikaFootstepBean.fromJson(Map<String, dynamic> srcJson) => _$MikaFootstepBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFootstepBeanToJson(this);

}

@JsonSerializable()
  class MikaFootstepItems extends Object {

  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'finish_codes')
  List<String>? finishCodes;

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'intro')
  String? intro;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'no_auto_show')
  bool? autoShow;
  MikaFootstepItems(this.createTime,this.finishCodes,this.id,this.name,this.img,this.sort,this.autoShow);

  factory MikaFootstepItems.fromJson(Map<String, dynamic> srcJson) => _$MikaFootstepItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFootstepItemsToJson(this);

}


  
