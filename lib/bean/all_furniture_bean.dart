import 'package:json_annotation/json_annotation.dart';

import '../view/main/bean/store_data.dart';

part 'all_furniture_bean.g.dart';


@JsonSerializable()
class AllFurnitureBean extends Object {

  @JsonKey(name: 'user_furniture_ids')
  List<int>? userFurnitureIds;

  @JsonKey(name: 'items')
  List<Furniture>? items;

  AllFurnitureBean(this.userFurnitureIds,this.items,);

  factory AllFurnitureBean.fromJson(Map<String, dynamic> srcJson) => _$AllFurnitureBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AllFurnitureBeanToJson(this);

}

  
