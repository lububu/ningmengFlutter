import 'package:json_annotation/json_annotation.dart';

import 'mika_tales_bean.dart';

part 'new_tale_bean.g.dart';

@JsonSerializable()
class NewTaleBean extends Object {
  @JsonKey(name: 'items')
  List<MikaTalesItems>? items;

  NewTaleBean(
    this.items,
  );

  factory NewTaleBean.fromJson(Map<String, dynamic> srcJson) =>
      _$NewTaleBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$NewTaleBeanToJson(this);
}
