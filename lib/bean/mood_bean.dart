import 'package:json_annotation/json_annotation.dart';

part 'mood_bean.g.dart';

@JsonSerializable()
class MoodBean extends Object {

  String moodStr;

  int day;

  String time;

  MoodBean(this.moodStr,this.day,this.time);

  factory MoodBean.fromJson(Map<String, dynamic> srcJson) => _$MoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MoodBeanToJson(this);

}