import 'package:json_annotation/json_annotation.dart';

import 'blueprint_bean.dart';
  
part 'current_activity_good_bean.g.dart';


@JsonSerializable()
  class CurrentActivityGoodBean extends Object {

  @JsonKey(name: 'hasTaken')
  bool? hasTaken;

  @JsonKey(name: 'coupon')
  int? coupon;

  @JsonKey(name: 'items')
  List<CurrentActivityGoodItem>? items;

  @JsonKey(name: 'activity')
  CurrentGoodActivity? activity;

  @JsonKey(name: 'theme')
  BlueprintBean? theme;

  CurrentActivityGoodBean(this.hasTaken,this.coupon,this.items,);

  factory CurrentActivityGoodBean.fromJson(Map<String, dynamic> srcJson) => _$CurrentActivityGoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CurrentActivityGoodBeanToJson(this);

}

  
@JsonSerializable()
  class CurrentActivityGoodItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'price')
  double? price;

  @JsonKey(name: 'product_id')
  String? productId;

  @JsonKey(name: 'coupon')
  int? coupon;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stone')
  int? stone;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'pay_count')
  int? payCount;

  @JsonKey(name: 'limit_num')
  int? limitNum;

  @JsonKey(name: 'discount_txt')
  String? discounTxt;

  bool? isShowOverlay = false;

  CurrentActivityGoodItem(this.id,this.name,this.price,this.productId,this.coupon,this.fish,this.stone,this.img,this.payCount,this.limitNum,this.discounTxt,this.isShowOverlay);

  factory CurrentActivityGoodItem.fromJson(Map<String, dynamic> srcJson) => _$CurrentActivityGoodItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CurrentActivityGoodItemToJson(this);

}

@JsonSerializable()
class CurrentGoodActivity extends Object {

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

  CurrentGoodActivity(this.id,this.name,this.img,this.startTime,this.endTime,);

  factory CurrentGoodActivity.fromJson(Map<String, dynamic> srcJson) => _$CurrentGoodActivityFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CurrentGoodActivityToJson(this);

}

  
