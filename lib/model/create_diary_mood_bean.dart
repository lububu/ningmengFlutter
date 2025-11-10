import 'package:json_annotation/json_annotation.dart';

part 'create_diary_mood_bean.g.dart';

@JsonSerializable()
class CreateDiaryMoodBean {
  CreateDiaryMoodBean({
    this.imgUrl,
    this.isSelected,
    this.describe,
    this.time
  });

  /// 已选择图片路径
  String? imgUrl;

  /// 是否选择
  bool? isSelected;

  /// 描述
  String? describe;

  /// 时间
  String? time;

  factory CreateDiaryMoodBean.fromJson(Map<String, dynamic> json) =>
      _$CreateDiaryMoodBeanFromJson(json);

  Map<String, dynamic> toJson() => _$CreateDiaryMoodBeanToJson(this);
}
