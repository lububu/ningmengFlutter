// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_bblueprint_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeBblueprintBean _$ExchangeBblueprintBeanFromJson(
        Map<String, dynamic> json) =>
    ExchangeBblueprintBean(
      (json['stones'] as num?)?.toInt(),
      (json['fish'] as num?)?.toInt(),
      json['theme_activity_user'] == null
          ? null
          : ThemeActivityUser.fromJson(
              json['theme_activity_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExchangeBblueprintBeanToJson(
        ExchangeBblueprintBean instance) =>
    <String, dynamic>{
      'stones': instance.stones,
      'fish': instance.fish,
      'theme_activity_user': instance.themeActivityUser,
    };
