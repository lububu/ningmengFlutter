import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';

part 'baby_task_bean.g.dart';

@JsonSerializable()
class BabyTaskBean extends Object {
  @JsonKey(name: 'user_task_ids')
  List<int>? userTaskIds;

  @JsonKey(name: 'items')
  List<BabyDayTask>? items;

  BabyTaskBean(
    this.userTaskIds,
    this.items,
  );

  factory BabyTaskBean.fromJson(Map<String, dynamic> srcJson) =>
      _$BabyTaskBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BabyTaskBeanToJson(this);
}

@JsonSerializable()
class BabyDayTask extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'hour')
  int? hour;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'times')
  int? times;

  @JsonKey(name: 'day')
  int? day;

  // 任务完成次数
  int completedNum = 0;

  bool finished = false;

  BabyDayTask(this.id, this.type, this.title, this.times, this.hour, this.day,
      {this.completedNum = 0, this.finished = false});

  factory BabyDayTask.fromJson(Map<String, dynamic> srcJson) =>
      _$BabyDayTaskFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BabyDayTaskToJson(this);
}

@JsonSerializable()
class DayFinishCache extends Object {
  @JsonKey(name: 'finishMap')
  Map<String, int>? finishMap;

  @JsonKey(name: 'date')
  String date;

  DayFinishCache(
    this.date,
    this.finishMap,
  );

  factory DayFinishCache.fromJson(Map<String, dynamic> srcJson) =>
      _$DayFinishCacheFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DayFinishCacheToJson(this);
}


///孵化完成到幼儿期
@JsonSerializable()
class BabyFinishResult extends Object {
  @JsonKey(name: 'level')
  int? level;
  @JsonKey(name: 'fish')
  int? fish;
  @JsonKey(name: 'awards')
  List<Awards>? awards;

  BabyFinishResult(
      this.level,
      this.fish,
      this.awards,
      );

  factory BabyFinishResult.fromJson(Map<String, dynamic> srcJson) =>
      _$BabyFinishResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$BabyFinishResultToJson(this);
}
