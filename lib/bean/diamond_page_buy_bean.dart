import 'package:json_annotation/json_annotation.dart'; 
  
part 'diamond_page_buy_bean.g.dart';


@JsonSerializable()
  class DiamondPageBuyBean extends Object {

  @JsonKey(name: 'items')
  List<DiamondPageBuyItem>? items;

  @JsonKey(name: 'paid_product_ids')
  List<String>? paidProductIds;

  @JsonKey(name: 'has_taken')
  bool? hasTaken;

  DiamondPageBuyBean(this.items,this.paidProductIds,this.hasTaken,);

  factory DiamondPageBuyBean.fromJson(Map<String, dynamic> srcJson) => _$DiamondPageBuyBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondPageBuyBeanToJson(this);

}

  
@JsonSerializable()
  class DiamondPageBuyItem extends Object {

  @JsonKey(name: 'product_id')
  String? productId;

  @JsonKey(name: 'stone')
  int? stone;

  @JsonKey(name: 'price')
  double? price;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'display')
  bool? display;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'img')
  String? img;

  DiamondPageBuyItem(this.productId,this.stone,this.price,this.sort,this.display,this.fish,this.img);

  factory DiamondPageBuyItem.fromJson(Map<String, dynamic> srcJson) => _$DiamondPageBuyItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondPageBuyItemToJson(this);

}

extension DiamondPageBuyItemExt on DiamondPageBuyItem {

  /// 检查当前商品是否已首次充值
  /// 传入 [paidProductIds] 列表
  /// 如果当前商品的 productId 存在于该列表中，则返回 true，表示已经首购过
  bool isFirstPay(List<String>? paidProductIds) {
    final productId = this.productId;
    return productId != null &&
        paidProductIds != null &&
        paidProductIds.contains(productId);
  }
}

  
