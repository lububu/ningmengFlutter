import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/public_activity_bean.dart';
import 'package:mika/bean/public_theme_bean.dart';
  
part 'design_detail_bean.g.dart';

@JsonSerializable()
  class DesignDetailBean extends Object {

  @JsonKey(name: 'activity')
  PublicActivityBean? activity;

  @JsonKey(name: 'theme')
  PublicThemeBean? theme;

  @JsonKey(name: 'theme_activity_user')
  ThemeActivityUser? themeActivityUser;

  DesignDetailBean(this.activity,this.theme,this.themeActivityUser,);

  factory DesignDetailBean.fromJson(Map<String, dynamic> srcJson) => _$DesignDetailBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DesignDetailBeanToJson(this);

}

  
@JsonSerializable()
  class ThemeActivityUser extends Object {

  @JsonKey(name: 'ssr_count')
  int? ssrCount;

  @JsonKey(name: 'coupon')
  int? coupon;

  @JsonKey(name: 'has_taken')
  bool? hasTaken;

  @JsonKey(name: 'ssr_make_count')
  int? ssrMakeCount;

  @JsonKey(name: 'sr_make_count')
  int? srMakeCount;

  ThemeActivityUser(this.ssrCount,this.coupon,this.hasTaken,this.ssrMakeCount, this.srMakeCount);

  factory ThemeActivityUser.fromJson(Map<String, dynamic> srcJson) => _$ThemeActivityUserFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ThemeActivityUserToJson(this);

}

  
