import 'package:json_annotation/json_annotation.dart';

part 'calendar_bean.g.dart';

/// 日历实体类
@JsonSerializable()
class CalendarBean {
  CalendarBean({
    this.day,
  });

  /// 日记日期
  String? day;

  /// 自己日记详细时间
  String? ownsTime;

  /// 对方日记详细时间
  String? otherTime;

  /// 自己日记心情
  String myMoodImg = "assets/images/season_my_default.png";

  /// 对方日记心情
  String otherMoodImg = "assets/images/season_other_default.png";

  factory CalendarBean.fromJson(Map<String, dynamic> json) =>
      _$CalendarBeanFromJson(json);

  Map<String, dynamic> toJson() => _$CalendarBeanToJson(this);
}
