import 'package:json_annotation/json_annotation.dart';

part 'regard_activitie_bean.g.dart';


@JsonSerializable()
class RegardActivitieBean extends Object {

  @JsonKey(name: 'items')
  List<RegardActivitieItem>? items;

  RegardActivitieBean(this.items,);

  factory RegardActivitieBean.fromJson(Map<String, dynamic> srcJson) => _$RegardActivitieBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RegardActivitieBeanToJson(this);

}


@JsonSerializable()
class RegardActivitieItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'goods')
  List<RegardActivitieGood>? goods;

  @JsonKey(name: 'good_ids')
  List<int>? goodIds;

  @JsonKey(name: 'expire')
  int? expire;

  RegardActivitieItem(this.id,this.name,this.goods,this.goodIds,this.expire,);

  factory RegardActivitieItem.fromJson(Map<String, dynamic> srcJson) => _$RegardActivitieItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RegardActivitieItemToJson(this);

}


@JsonSerializable()
class RegardActivitieGood extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'activity_id')
  int? activityId;

  @JsonKey(name: 'product_id')
  String? productId;

  @JsonKey(name: 'price')
  double? price;

  @JsonKey(name: 'stone')
  int? stone;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'ad_coupon')
  int? adCoupon;

  @JsonKey(name: 'sort')
  int? sort;

  RegardActivitieGood(this.id,this.name,this.activityId,this.productId,this.price,this.stone,this.fish,this.adCoupon,this.sort,);

  factory RegardActivitieGood.fromJson(Map<String, dynamic> srcJson) => _$RegardActivitieGoodFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RegardActivitieGoodToJson(this);
}


