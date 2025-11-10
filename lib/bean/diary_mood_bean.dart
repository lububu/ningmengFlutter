import 'package:json_annotation/json_annotation.dart';

part 'diary_mood_bean.g.dart';


@JsonSerializable()
class DiaryMoodBean extends Object {

  @JsonKey(name: 'items')
  List<Items> items;

  DiaryMoodBean(this.items,);

  factory DiaryMoodBean.fromJson(Map<String, dynamic> srcJson) => _$DiaryMoodBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiaryMoodBeanToJson(this);

}

@JsonSerializable()
class Items extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'user_code')
  String userCode;

  @JsonKey(name: 'mood')
  String mood;

  @JsonKey(name: 'time')
  String time;

  Items(this.id,this.userCode,this.mood,this.time,);

  factory Items.fromJson(Map<String, dynamic> srcJson) => _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

}


