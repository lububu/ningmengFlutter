import 'package:json_annotation/json_annotation.dart'; 
  
part 'public_activity_bean.g.dart';

@JsonSerializable()
  class PublicActivityBean extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'start_time')
  int? startTime;

  @JsonKey(name: 'end_time')
  int? endTime;

  @JsonKey(name: 'detail_img')
  String? detailImg;

  @JsonKey(name: 'make_count')
  int? makeCount;

  @JsonKey(name: 'ssr_total')
  int? ssrTotal;

  @JsonKey(name: 'sr_total')
  int? srTotal;

  @JsonKey(name: 'ssr_furniture_ids')
  List<int>? ssrFurnitureIds;

  @JsonKey(name: 'sr_furniture_ids')
  List<int>? srFurnitureIds;

  @JsonKey(name: 'exchange_stone')
  int? exchangeStone;

  PublicActivityBean(this.id,this.name,this.img,this.startTime,this.endTime,this.detailImg,this.makeCount,this.ssrTotal,this.srTotal,this.ssrFurnitureIds, this.srFurnitureIds, this.exchangeStone);

  factory PublicActivityBean.fromJson(Map<String, dynamic> srcJson) => _$PublicActivityBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PublicActivityBeanToJson(this);

}

  
