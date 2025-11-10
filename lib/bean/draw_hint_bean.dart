import 'package:json_annotation/json_annotation.dart';

part 'draw_hint_bean.g.dart';

@JsonSerializable()
class DrawHintBean extends Object {
  bool isHint;
  String hintText;

  DrawHintBean(
      this.isHint,
      this.hintText
      );

  factory DrawHintBean.fromJson(Map<String, dynamic> srcJson) =>
      _$DrawHintBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DrawHintBeanToJson(this);
}