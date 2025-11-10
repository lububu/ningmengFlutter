import 'package:json_annotation/json_annotation.dart';

import '../view/main/bean/store_data.dart';
part 'sign_info.g.dart';

@JsonSerializable()
class SignInfo extends Object {
  @JsonKey(name: 'days')
  List<int>? days;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  @JsonKey(name: 'full_award')
  Awards? full_award;

  @JsonKey(name: 'has_full')
  bool has_full = false;

  SignInfo(this.days, this.awards, this.full_award, {this.has_full = false});

  factory SignInfo.fromJson(Map<String, dynamic> srcJson) =>
      _$SignInfoFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SignInfoToJson(this);
}

@JsonSerializable()
class SignResult extends Object {
  @JsonKey(name: 'fish')
  int fish;

  @JsonKey(name: 'awards')
  List<Awards> awards;

  SignResult(
    this.fish,
    this.awards,
  );

  factory SignResult.fromJson(Map<String, dynamic> srcJson) =>
      _$SignResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SignResultToJson(this);
}

@JsonSerializable()
class Awards extends Object {
  @JsonKey(name: 'type')
  String type;

  @JsonKey(name: 'count')
  int count;

  bool isSign = false;

  @JsonKey(name: 'furniture')
  Furniture? furniture;

  Awards(this.type, {this.count = 0, this.furniture, this.isSign = false});

  factory Awards.fromJson(Map<String, dynamic> srcJson) =>
      _$AwardsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AwardsToJson(this);

  String getDailyWeekString(int index) {
    switch (index) {
      case 0:
        return '一';
      case 1:
        return '二';
      case 2:
        return '三';
      case 3:
        return '四';
      case 4:
        return '五';
      case 5:
        return '六';
      default:
        return '日';
    }
  }
}
