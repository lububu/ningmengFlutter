import 'package:json_annotation/json_annotation.dart';

part 'auto_destroy_result.g.dart';

@JsonSerializable()
class AutoDestroyResult extends Object {
  @JsonKey(name: 'auto_destroy_time')
  int autoDestroyTime;

  AutoDestroyResult(
    this.autoDestroyTime,
  );

  factory AutoDestroyResult.fromJson(Map<String, dynamic> srcJson) =>
      _$AutoDestroyResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AutoDestroyResultToJson(this);
}
