import 'package:json_annotation/json_annotation.dart'; 
  
part 'diamond_roulette_bean.g.dart';


@JsonSerializable()
  class DiamondRouletteBean extends Object {

  @JsonKey(name: 'hasTaken')
  bool? hasTaken;

  @JsonKey(name: 'remainTimes')
  int? remainTimes;

  @JsonKey(name: 'lastLotteryTime')
  int? lastLotteryTime;

  @JsonKey(name: 'items')
  List<DiamondRouletteItem>? items;

  DiamondRouletteBean(this.hasTaken,this.remainTimes,this.lastLotteryTime,this.items,);

  factory DiamondRouletteBean.fromJson(Map<String, dynamic> srcJson) => _$DiamondRouletteBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondRouletteBeanToJson(this);

}

  
@JsonSerializable()
  class DiamondRouletteItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'num')
  int? num;

  @JsonKey(name: 'display')
  bool? display;

  DiamondRouletteItem(this.id,this.type,this.num,this.display,);

  factory DiamondRouletteItem.fromJson(Map<String, dynamic> srcJson) => _$DiamondRouletteItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiamondRouletteItemToJson(this);

}

  
