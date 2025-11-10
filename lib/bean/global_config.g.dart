// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GlobalConfig _$GlobalConfigFromJson(Map<String, dynamic> json) => GlobalConfig(
      unLockRoomFish: (json['unlock_room_fish'] as num?)?.toInt(),
      qqGroupNumber: json['qq_group_number'] as String?,
      iosqqGroupNumber: json['ios_qq_group_number'] as String?,
      paintingFish: (json['painting_fish'] as num?)?.toInt(),
      changeMikaNameFish: (json['change_mika_name_fish'] as num?)?.toInt(),
      chengeHeadFish: (json['chenge_head_fish'] as num?)?.toInt(),
      interactionGameTipFish:
          (json['interaction_game_tip_fish'] as num?)?.toInt(),
      liveRewardMultiple: (json['live_reward_multiple'] as num?)?.toInt(),
      liveRewardMultipleByLevel:
          (json['live_reward_multiple_by_level'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList(),
      fishPagePuyInstructions: json['fish_page_puy_instructions'] as String?,
      stonePagePuyInstructions: json['stone_page_puy_instructions'] as String?,
      blueprintPagePuyInstructions:
          json['blueprint_page_puy_instructions'] as String?,
      vipPagePuyInstructions: json['vip_page_puy_instructions'] as String?,
      defaultPayway: json['default_payway'] as String?,
      rOdds: (json['r_odds'] as num?)?.toInt(),
      srOdds: (json['sr_odds'] as num?)?.toInt(),
      ssrOdds: (json['ssr_odds'] as num?)?.toInt(),
    )
      ..unLockRoomFishList = (json['unlock_room_fish_list'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList()
      ..splashOpenChannel = (json['splash_open_channel'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..restoreOrderConfig = json['restore_order_config'] == null
          ? null
          : RestoreOrderConfig.fromJson(
              json['restore_order_config'] as Map<String, dynamic>);

Map<String, dynamic> _$GlobalConfigToJson(GlobalConfig instance) =>
    <String, dynamic>{
      'unlock_room_fish': instance.unLockRoomFish,
      'unlock_room_fish_list': instance.unLockRoomFishList,
      'qq_group_number': instance.qqGroupNumber,
      'ios_qq_group_number': instance.iosqqGroupNumber,
      'painting_fish': instance.paintingFish,
      'change_mika_name_fish': instance.changeMikaNameFish,
      'chenge_head_fish': instance.chengeHeadFish,
      'interaction_game_tip_fish': instance.interactionGameTipFish,
      'live_reward_multiple': instance.liveRewardMultiple,
      'live_reward_multiple_by_level': instance.liveRewardMultipleByLevel,
      'splash_open_channel': instance.splashOpenChannel,
      'fish_page_puy_instructions': instance.fishPagePuyInstructions,
      'stone_page_puy_instructions': instance.stonePagePuyInstructions,
      'blueprint_page_puy_instructions': instance.blueprintPagePuyInstructions,
      'vip_page_puy_instructions': instance.vipPagePuyInstructions,
      'default_payway': instance.defaultPayway,
      'restore_order_config': instance.restoreOrderConfig,
      'r_odds': instance.rOdds,
      'sr_odds': instance.srOdds,
      'ssr_odds': instance.ssrOdds,
    };

RestoreOrderConfig _$RestoreOrderConfigFromJson(Map<String, dynamic> json) =>
    RestoreOrderConfig(
      (json['money'] as num).toInt(),
      (json['ios_money'] as num).toInt(),
      json['ios_product_id'] as String,
    );

Map<String, dynamic> _$RestoreOrderConfigToJson(RestoreOrderConfig instance) =>
    <String, dynamic>{
      'money': instance.money,
      'ios_money': instance.iosMoney,
      'ios_product_id': instance.iosProductId,
    };
