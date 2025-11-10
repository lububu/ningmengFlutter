import 'package:json_annotation/json_annotation.dart';

part 'phone_round_config.g.dart';


@JsonSerializable()
  class PhoneRoundConfig extends Object {

  @JsonKey(name: 'items')
  List<RoundConfigItems>? items;

  PhoneRoundConfig(this.items,);

  factory PhoneRoundConfig.fromJson(Map<String, dynamic> srcJson) => _$PhoneRoundConfigFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PhoneRoundConfigToJson(this);

}


@JsonSerializable()
  class RoundConfigItems extends Object {


  @JsonKey(name: 'cate')
  String cate;

  @JsonKey(name: 'children')
  List<String> children;

  RoundConfigItems(this.cate,this.children);

  factory RoundConfigItems.fromJson(Map<String, dynamic> srcJson) => _$RoundConfigItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$RoundConfigItemsToJson(this);

}

  
