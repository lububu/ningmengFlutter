import 'package:json_annotation/json_annotation.dart';

import 'act_answer_detail_result.dart';

part 'tacit_perform_bean.g.dart';

@JsonSerializable()
class TacitPerformBean extends Object {
  @JsonKey(name: 'items')
  List<ActAnswerDetailResult>? items;

  TacitPerformBean(
    this.items,
  );

  factory TacitPerformBean.fromJson(Map<String, dynamic> srcJson) =>
      _$TacitPerformBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$TacitPerformBeanToJson(this);
}
