import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'mika_festivals_bean.g.dart';


@JsonSerializable()
  class MikaFestivalsBean extends Object {

  @JsonKey(name: 'items')
  List<MikaFestivalItem>? items;

  MikaFestivalsBean(this.items,);

  factory MikaFestivalsBean.fromJson(Map<String, dynamic> srcJson) => _$MikaFestivalsBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFestivalsBeanToJson(this);

}

  
@JsonSerializable()
  class MikaFestivalItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'day')
  int? day;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'time')
  int? time;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  MikaFestivalItem(this.id,this.type,this.day,this.name,this.img,this.time,);

  factory MikaFestivalItem.fromJson(Map<String, dynamic> srcJson) => _$MikaFestivalItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaFestivalItemToJson(this);

}

  
