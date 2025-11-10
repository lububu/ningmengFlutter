import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';

part 'offline_time_result.g.dart';

@JsonSerializable()
class OfflineTimeResult extends Object {
  @JsonKey(name: 'accrue_time')
  int? accrueTime;

  @JsonKey(name: 'max_fish')
  int? maxFish;
  //月卡加成鱼干数
  @JsonKey(name: 'bonus')
  int? bonus;


  @JsonKey(name: 'award')
  Awards? award;

  OfflineTimeResult({
    this.accrueTime,
    this.award,
    this.maxFish
  });

  factory OfflineTimeResult.fromJson(Map<String, dynamic> srcJson) =>
      _$OfflineTimeResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OfflineTimeResultToJson(this);
}

@JsonSerializable()
class OfflineTakeResult extends Object {
  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  OfflineTakeResult({
    this.fish,
    this.awards,
  });

  factory OfflineTakeResult.fromJson(Map<String, dynamic> srcJson) =>
      _$OfflineTakeResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OfflineTakeResultToJson(this);
}
