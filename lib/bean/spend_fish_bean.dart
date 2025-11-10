import 'package:json_annotation/json_annotation.dart';

part 'spend_fish_bean.g.dart';

@JsonSerializable()
class SpendFishBean {
  SpendFishBean({this.fish, this.stones, this.adCoupon, this.vips});

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'ad_coupon')
  int? adCoupon;

  @JsonKey(name: 'vips')
  List<Vips>? vips;

  @JsonKey(name: 'other_vips')
  List<Vips>? otherVips;

  factory SpendFishBean.fromJson(Map<String, dynamic> json) =>
      _$SpendFishBeanFromJson(json);

  Map<String, dynamic> toJson() => _$SpendFishBeanToJson(this);
}

extension SpendFishBeanExtension on SpendFishBean {
  bool isVip() {
    if (vips == null || vips!.isEmpty) {
      return false;
    }
    for (var vip in vips!) {
      if (vip.expire >= DateTime.now().millisecondsSinceEpoch) {
        return true;
      }
    }
    return false;
  }

  bool isOtherVip() {
    if (otherVips == null || otherVips!.isEmpty) {
      return false;
    }
    for (var vip in otherVips!) {
      if (vip.expire >= DateTime.now().millisecondsSinceEpoch) {
        return true;
      }
    }
    return false;
  }
}

@JsonSerializable()
class Vips extends Object {
  @JsonKey(name: 'type')
  String type;

  @JsonKey(name: 'expire')
  int expire;

  Vips(
    this.type,
    this.expire,
  );

  factory Vips.fromJson(Map<String, dynamic> srcJson) =>
      _$VipsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$VipsToJson(this);
}
