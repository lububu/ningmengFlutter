// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'red_hot_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RedHotData _$RedHotDataFromJson(Map<String, dynamic> json) => RedHotData(
      new_letter: json['new_letter'] as bool? ?? false,
      new_message: json['new_message'] as bool? ?? false,
      new_question: json['new_question'] as bool? ?? false,
      new_fish_pack: json['new_fish_pack'] as bool? ?? false,
      new_stone_pack: json['new_stone_pack'] as bool? ?? false,
      new_coupon_pack: json['new_coupon_pack'] as bool? ?? false,
      new_lottery: json['new_lottery'] as bool? ?? false,
      new_vip_pack: json['new_vip_pack'] as bool? ?? false,
      new_pack_message: json['new_pack_message'] as bool? ?? false,
    );

Map<String, dynamic> _$RedHotDataToJson(RedHotData instance) =>
    <String, dynamic>{
      'new_letter': instance.new_letter,
      'new_question': instance.new_question,
      'new_message': instance.new_message,
      'new_fish_pack': instance.new_fish_pack,
      'new_stone_pack': instance.new_stone_pack,
      'new_coupon_pack': instance.new_coupon_pack,
      'new_lottery': instance.new_lottery,
      'new_vip_pack': instance.new_vip_pack,
      'new_pack_message': instance.new_pack_message,
    };
