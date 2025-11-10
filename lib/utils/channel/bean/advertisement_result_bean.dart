import 'package:json_annotation/json_annotation.dart';

part 'advertisement_result_bean.g.dart';

@JsonSerializable()
class AdvertisementResultBean {
  AdvertisementResultBean({
    this.rewardName,
    this.rewardAmount,
    this.rewardPropose,
  });

  // 奖励名称
  String? rewardName;

  // 奖励数量
  int? rewardAmount;

  // 发放的奖励比例
  double? rewardPropose;

  factory AdvertisementResultBean.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementResultBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementResultBeanToJson(this);
}
