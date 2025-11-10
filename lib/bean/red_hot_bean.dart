import 'package:json_annotation/json_annotation.dart';

part 'red_hot_bean.g.dart';

@JsonSerializable(explicitToJson: true)
class RedHotData {
  bool new_letter = false;

  bool new_question = false;
  bool new_message = false;

  bool new_fish_pack = false;
  bool new_stone_pack = false;
  bool new_coupon_pack = false;
  bool new_lottery = false;
  bool new_vip_pack = false;

  bool new_pack_message = false;

  RedHotData({
    this.new_letter = false,
    this.new_message = false,
    this.new_question = false,

    this.new_fish_pack = false,
    this.new_stone_pack = false,
    this.new_coupon_pack = false,
    this.new_lottery = false,
    this.new_vip_pack = false,

    this.new_pack_message = false,
  });

  factory RedHotData.fromJson(Map<String, dynamic> json) =>
      _$RedHotDataFromJson(json);

  Map<String, dynamic> toJson() => _$RedHotDataToJson(this);
}
