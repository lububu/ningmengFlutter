import 'package:json_annotation/json_annotation.dart';

part 'witch_poison_result.g.dart';

@JsonSerializable()
class WitchPoisonResult extends Object {
  @JsonKey(name: 'roomId')
  String roomId;

  @JsonKey(name: 'code')
  String code;

  WitchPoisonResult(this.roomId, this.code);

  factory WitchPoisonResult.fromJson(Map<String, dynamic> srcJson) =>
      _$WitchPoisonResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$WitchPoisonResultToJson(this);
}
