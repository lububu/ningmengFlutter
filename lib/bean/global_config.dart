import 'package:json_annotation/json_annotation.dart';

part 'global_config.g.dart';

@JsonSerializable()
class GlobalConfig extends Object {
  @JsonKey(name: 'unlock_room_fish')
  int? unLockRoomFish;
  @JsonKey(name: 'unlock_room_fish_list')
  List<int>? unLockRoomFishList;

  @JsonKey(name: 'qq_group_number')
  String? qqGroupNumber;

  @JsonKey(name: 'ios_qq_group_number')
  String? iosqqGroupNumber;

  @JsonKey(name: 'painting_fish')
  int? paintingFish;

  @JsonKey(name: 'change_mika_name_fish')
  int? changeMikaNameFish;

  @JsonKey(name: 'chenge_head_fish')
  int? chengeHeadFish;

  @JsonKey(name: 'interaction_game_tip_fish')
  int? interactionGameTipFish;

  @JsonKey(name: 'live_reward_multiple')
  int? liveRewardMultiple;

  ///直播打赏看视频倍数，根据等级映射
  @JsonKey(name: 'live_reward_multiple_by_level')
  List<int>? liveRewardMultipleByLevel;


  ///需要展示开屏的渠道，如果配置里边包含all，或者当前渠道就说明要展示开屏光改
  @JsonKey(name: 'splash_open_channel')
  List<String>? splashOpenChannel;

  @JsonKey(name: 'fish_page_puy_instructions')
  String? fishPagePuyInstructions;

  @JsonKey(name: 'stone_page_puy_instructions')
  String? stonePagePuyInstructions;

  @JsonKey(name: 'blueprint_page_puy_instructions')
  String? blueprintPagePuyInstructions;

  @JsonKey(name: 'vip_page_puy_instructions')
  String? vipPagePuyInstructions;

  @JsonKey(name: 'default_payway')
  String? defaultPayway;

  @JsonKey(name: 'restore_order_config')
  RestoreOrderConfig? restoreOrderConfig;

  @JsonKey(name: 'r_odds')
  int? rOdds;

  @JsonKey(name: 'sr_odds')
  int? srOdds;

  @JsonKey(name: 'ssr_odds')
  int? ssrOdds;

  GlobalConfig(
      {this.unLockRoomFish,
      this.qqGroupNumber,
      this.iosqqGroupNumber,
      this.paintingFish,
      this.changeMikaNameFish,
      this.chengeHeadFish,
      this.interactionGameTipFish,
      this.liveRewardMultiple,
      this.liveRewardMultipleByLevel,
      this.fishPagePuyInstructions,
      this.stonePagePuyInstructions,
      this.blueprintPagePuyInstructions,
      this.vipPagePuyInstructions,
      this.defaultPayway,
      this.rOdds,
      this.srOdds,
      this.ssrOdds});

  factory GlobalConfig.fromJson(Map<String, dynamic> srcJson) =>
      _$GlobalConfigFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GlobalConfigToJson(this);
}


@JsonSerializable()
class RestoreOrderConfig extends Object {

  @JsonKey(name: 'money')
  int money;

  @JsonKey(name: 'ios_money')
  int iosMoney;

  @JsonKey(name: 'ios_product_id')
  String iosProductId;

  RestoreOrderConfig(this.money,this.iosMoney,this.iosProductId,);

  factory RestoreOrderConfig.fromJson(Map<String, dynamic> srcJson) => _$RestoreOrderConfigFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RestoreOrderConfigToJson(this);

}

