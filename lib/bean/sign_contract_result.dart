import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/mika_footstep_bean.dart';
import 'package:mika/bean/user_bean.dart';

import '../view/main/bean/store_data.dart';
import 'mika_tales_bean.dart';

part 'sign_contract_result.g.dart';

@JsonSerializable()
class SignContractResult extends HatchBean {
  @JsonKey(name: 'awards')
  List<Awards>? awards;

  SignContractResult({this.awards});

  factory SignContractResult.fromJson(Map<String, dynamic> srcJson) =>
      _$SignContractResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SignContractResultToJson(this);
}

@JsonSerializable()
class Awards extends Object {
  ///fish furniture footstep tale
  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'dataId')
  int? dataId;

  @JsonKey(name: 'furniture')
  Furniture? furniture;

  @JsonKey(name: 'footstep')
  MikaFootstepItems? footstep;

  ///四格漫画数据
  @JsonKey(name: 'tale')
  MikaTalesItems? tale;

  dynamic otherData;

  ///完成后的动作
  String? action;

  int priority = 1;

  String? source;

  String? couponName;
  String? couponImg;

  Awards(
    this.type, {
    this.furniture,
    this.footstep,
    this.tale,
    this.count,
    this.dataId,
    this.otherData,
    this.action,
    this.source,
    this.priority = 1,
    this.couponName,
    this.couponImg,
  });

  factory Awards.fromJson(Map<String, dynamic> srcJson) =>
      _$AwardsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AwardsToJson(this);
}
