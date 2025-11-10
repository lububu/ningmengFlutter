// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_detail_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DesignDetailBean _$DesignDetailBeanFromJson(Map<String, dynamic> json) =>
    DesignDetailBean(
      json['activity'] == null
          ? null
          : PublicActivityBean.fromJson(
              json['activity'] as Map<String, dynamic>),
      json['theme'] == null
          ? null
          : PublicThemeBean.fromJson(json['theme'] as Map<String, dynamic>),
      json['theme_activity_user'] == null
          ? null
          : ThemeActivityUser.fromJson(
              json['theme_activity_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DesignDetailBeanToJson(DesignDetailBean instance) =>
    <String, dynamic>{
      'activity': instance.activity,
      'theme': instance.theme,
      'theme_activity_user': instance.themeActivityUser,
    };

ThemeActivityUser _$ThemeActivityUserFromJson(Map<String, dynamic> json) =>
    ThemeActivityUser(
      (json['ssr_count'] as num?)?.toInt(),
      (json['coupon'] as num?)?.toInt(),
      json['has_taken'] as bool?,
      (json['ssr_make_count'] as num?)?.toInt(),
      (json['sr_make_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ThemeActivityUserToJson(ThemeActivityUser instance) =>
    <String, dynamic>{
      'ssr_count': instance.ssrCount,
      'coupon': instance.coupon,
      'has_taken': instance.hasTaken,
      'ssr_make_count': instance.ssrMakeCount,
      'sr_make_count': instance.srMakeCount,
    };
