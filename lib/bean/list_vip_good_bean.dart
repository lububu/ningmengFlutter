import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';
  
part 'list_vip_good_bean.g.dart';


@JsonSerializable()
  class ListVipGoodBean extends Object {

  @JsonKey(name: 'items')
  List<ListVipGoodItem>? items;

  @JsonKey(name: 'user_vips')
  List<UserVipItem>? userVips;

  ListVipGoodBean(this.items,this.userVips,);

  factory ListVipGoodBean.fromJson(Map<String, dynamic> srcJson) => _$ListVipGoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListVipGoodBeanToJson(this);

}

  
@JsonSerializable()
  class ListVipGoodItem extends Object {

  @JsonKey(name: 'product_id')
  String? productId;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'price')
  double? price;

  @JsonKey(name: 'day')
  int? day;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'discount_txt')
  String? discountTxt;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'daily_awards')
  List<Awards>? dailyAwards;

  ListVipGoodItem(this.productId,this.type,this.price,this.day,this.name,this.discountTxt,this.awards,this.dailyAwards,);

  factory ListVipGoodItem.fromJson(Map<String, dynamic> srcJson) => _$ListVipGoodItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ListVipGoodItemToJson(this);

}

@JsonSerializable()
  class UserVipItem extends Object {

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'expire')
  int? expire;

  @JsonKey(name: 'has_take')
  bool? hasTake;

  UserVipItem(this.type,this.expire,this.hasTake,);

  factory UserVipItem.fromJson(Map<String, dynamic> srcJson) => _$UserVipItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$UserVipItemToJson(this);

}

  
