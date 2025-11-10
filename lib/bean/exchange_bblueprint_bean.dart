import 'package:json_annotation/json_annotation.dart';

import 'design_detail_bean.dart';
  
part 'exchange_bblueprint_bean.g.dart';


@JsonSerializable()
  class ExchangeBblueprintBean extends Object {

  @JsonKey(name: 'stones')
  int? stones;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'theme_activity_user')
  ThemeActivityUser? themeActivityUser;

  ExchangeBblueprintBean(this.stones,this.fish,this.themeActivityUser);

  factory ExchangeBblueprintBean.fromJson(Map<String, dynamic> srcJson) => _$ExchangeBblueprintBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ExchangeBblueprintBeanToJson(this);

}

  
